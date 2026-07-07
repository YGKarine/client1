#include <QApplication>
#include <QMainWindow>
#include <QPushButton>
#include <QVBoxLayout>
#include <QWidget>

int main(int argc, char* argv[]) {
    QApplication app(argc, argv);
    QMainWindow window;
    window.setWindowTitle("Camera Monitoring Client");
    window.resize(900, 600);

    QWidget* centralWidget = new QWidget(&window);
    QVBoxLayout* layout = new QVBoxLayout(centralWidget);

    QPushButton* connectButton = new QPushButton("Connect", centralWidget);
    QPushButton* disconnectButton = new QPushButton("Disconnect", centralWidget);
    layout->addWidget(connectButton);
    layout->addWidget(disconnectButton);

    window.setCentralWidget(centralWidget);
    window.show();
    return app.exec();
}
