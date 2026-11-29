#-----------------------------------------------------------------------------
# Variáveis exportadas pelo run_first.sh (lidas via $env)
#-----------------------------------------------------------------------------
proc env_required {name} {
    global env
    if {![info exists env($name)] || $env($name) eq ""} {
        puts "ERRO: variavel de ambiente '$name' nao definida. Execute via run_first.sh"
        exit 1
    }
    return $env($name)
}

# Design
set DESIGNS     [env_required DESIGNS]
set HDL_NAME    [env_required HDL_NAME]
set RTL_FILES   [env_required RTL_FILES]

# Tecnologia da rodada atual (chave do dicionario: 045 ou 180)
set TECH        [env_required LIB]
set LIBRARY     [env_required LIBRARY]   ;# arquivo .lib (Liberty)

# Diretorios do projeto
set PROJECT_DIR   [env_required PROJECT_DIR]
set LIB_DIR       [env_required LIB_DIR]
set SOURCE_DIR    [env_required SOURCE_DIR]
set TB_DIR        [env_required TB_DIR]
set RTL_DIR       [env_required RTL_DIR]
set SYNTHESIS_DIR [env_required SYNTHESIS_DIR]
set REPORT_DIR    [env_required REPORT_DIR]
set OUTPUT_DIR    [env_required OUTPUT_DIR]
set WORK_DIR      [env_required WORK_DIR]