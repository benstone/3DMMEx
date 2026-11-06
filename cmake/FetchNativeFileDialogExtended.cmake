include(FetchContent)

FetchContent_Declare(
    nativefiledialog-extended
    GIT_REPOSITORY https://github.com/btzy/nativefiledialog-extended
)

option(NFD_PORTAL "Use XDG portal for native file dialogs" ON)
FetchContent_MakeAvailable(
    nativefiledialog-extended
)
