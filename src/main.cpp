#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>
#include <QStandardPaths>
#include <QDir>
#include <QFile>
#include <QDateTime>
#include <QJsonArray>
#include <QJsonDocument>
#include <QJsonObject>
#include <QVariantList>
#include <QVariantMap>
#include <QObject>
#include <QTimer>
#include <QElapsedTimer>

class DeskStore : public QObject {
    Q_OBJECT
    Q_PROPERTY(QVariantList tasks READ tasks NOTIFY tasksChanged)
    Q_PROPERTY(QString note READ note WRITE setNote NOTIFY noteChanged)
    Q_PROPERTY(int focusMinutes READ focusMinutes NOTIFY focusMinutesChanged)
    Q_PROPERTY(bool running READ timerRunning NOTIFY timerChanged)
    Q_PROPERTY(int remainingSeconds READ remainingSeconds NOTIFY timerChanged)
public:
    explicit DeskStore(QObject *parent = nullptr) : QObject(parent) {
        const QString dir = QStandardPaths::writableLocation(QStandardPaths::AppDataLocation);
        QDir().mkpath(dir);
        m_file.setFileName(dir + "/nova-data.json");
        load();
        m_clock.setInterval(1000);
        connect(&m_clock, &QTimer::timeout, this, [this] {
            if (m_remaining > 0) {
                --m_remaining;
                emit timerChanged();
            }
            if (m_remaining == 0 && m_running) {
                m_running = false;
                m_focusMinutes += m_sessionMinutes;
                save();
                emit focusMinutesChanged();
                emit timerFinished();
            }
        });
    }
    QVariantList tasks() const { return m_tasks; }
    QString note() const { return m_note; }
    void setNote(const QString &value) {
        if (m_note == value) return;
        m_note = value;
        save();
        emit noteChanged();
    }
    int focusMinutes() const { return m_focusMinutes; }
    Q_INVOKABLE void addTask(const QString &text) {
        const QString clean = text.trimmed();
        if (clean.isEmpty()) return;
        m_tasks.prepend(QVariantMap{{"id", QString::number(QDateTime::currentMSecsSinceEpoch())}, {"text", clean}, {"done", false}});
        save(); emit tasksChanged();
    }
    Q_INVOKABLE void toggleTask(const QString &id) {
        for (auto &item : m_tasks) {
            auto map = item.toMap();
            if (map.value("id").toString() == id) {
                map["done"] = !map.value("done").toBool();
                item = map; break;
            }
        }
        save(); emit tasksChanged();
    }
    Q_INVOKABLE void deleteTask(const QString &id) {
        for (qsizetype i = 0; i < m_tasks.size(); ++i) {
            if (m_tasks[i].toMap().value("id").toString() == id) {
                m_tasks.removeAt(i); break;
            }
        }
        save(); emit tasksChanged();
    }
    Q_INVOKABLE void startTimer(int minutes) {
        if (minutes < 1 || minutes > 180) return;
        m_sessionMinutes = minutes;
        m_remaining = minutes * 60;
        m_running = true;
        m_clock.start();
        emit timerChanged();
    }
    Q_INVOKABLE void pauseTimer() { m_running = false; m_clock.stop(); emit timerChanged(); }
    Q_INVOKABLE void resumeTimer() { if (m_remaining > 0) { m_running = true; m_clock.start(); emit timerChanged(); } }
    Q_INVOKABLE void resetTimer(int minutes) { m_clock.stop(); m_running = false; m_sessionMinutes = minutes; m_remaining = minutes * 60; emit timerChanged(); }
    bool timerRunning() const { return m_running; }
    int remainingSeconds() const { return m_remaining; }
signals:
    void tasksChanged();
    void noteChanged();
    void focusMinutesChanged();
    void timerChanged();
    void timerFinished();
private:
    void load() {
        if (!m_file.open(QIODevice::ReadOnly)) return;
        const auto doc = QJsonDocument::fromJson(m_file.readAll());
        m_file.close();
        const auto obj = doc.object();
        m_tasks = obj.value("tasks").toVariant().toList();
        m_note = obj.value("note").toString();
        m_focusMinutes = obj.value("focusMinutes").toInt();
    }
    void save() {
        if (!m_file.open(QIODevice::WriteOnly)) return;
        QJsonObject obj;
        obj["tasks"] = QJsonArray::fromVariantList(m_tasks);
        obj["note"] = m_note;
        obj["focusMinutes"] = m_focusMinutes;
        m_file.write(QJsonDocument(obj).toJson(QJsonDocument::Compact));
        m_file.close();
    }
    QFile m_file;
    QVariantList m_tasks;
    QString m_note;
    int m_focusMinutes = 0;
    int m_remaining = 25 * 60;
    int m_sessionMinutes = 25;
    bool m_running = false;
    QTimer m_clock;
};

int main(int argc, char *argv[]) {
    QGuiApplication app(argc, argv);
    QGuiApplication::setApplicationName("NOVA Desk");
    QGuiApplication::setOrganizationName("NOVA Studio");
    DeskStore store;
    QQmlApplicationEngine engine;
    engine.rootContext()->setContextProperty("desk", &store);
    engine.loadFromModule("NovaDesk", "Main");
    if (engine.rootObjects().isEmpty()) return -1;
    return app.exec();
}
#include "main.moc"
