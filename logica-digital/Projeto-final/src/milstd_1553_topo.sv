module milstd_1553_topo (
    input clk_m, // 16 MHz, superior ao clock base do codificador/decodificador
    input reset_m, // reset ativo alto, síncrono ao clock clk_m
    
    // Interface de recepção - sinais sincronos a clk_m
    output dado_valido, // direto do decodificador_manchester 
    output [15:0] dado, // direto do decodificador_manchester 
    output sync,  // direto do decodificador_manchester 
    output paridade_ok     // direto do decodificador_manchester .

    // Interface de transmissão:
    input clk_d, // clock somente da entrada de dados, pode ser 1 MHz a 100 MHz
    input reset_d, // reset ativo alto, síncrono ao clock clk_d// sinais a seguir são síncronos ao clock clk_d
    input [15:0] dados_tx, // entrada de dados para a fila de transmissão corresponde aos bits entre sync e 
    //paridade na palavra, sem diferenciaros campos das palavras de comando e status.
    
    input tx_dv, // sinalização ativa alta de dado válido para transmissão - ficará ativo de 1 a 16 vezes antes de sinalizar tx_inicia ser ativado
    // na primeira vez que for ativado corresponderá ao que deve ser transmitido na palavra (word) tipo comando (command word), 
    //o restantetipo dado (data word) com objetivo de formar uma fila de tudo o que deve ser transmitido
    
    input tx_inicia, // sinalização ativa alta que dá gatilho para começar a transmissão do pacote quando permanecer por 1 ciclo de clk_d alta.
    // tx_dv e tx_inicia nunca estarão ativo simultaneamente
    
    output tx_pronto // sinaliza que terminou a transmissão de todas as palavras, ativo por 1 ciclo de clk_d
    );



endmodule