use cxx_qt_build::{CxxQtBuilder, QmlModule};

fn main() {
    CxxQtBuilder::new_qml_module(QmlModule::new("org.clearchat").qml_file("qml/main.qml"))
        .file("src/cxxqt_object.rs")
        .qrc_resources(["qml/fonts/Atkinson_Hyperlegible/AtkinsonHyperlegible-Regular.ttf"])
        .build();
}
