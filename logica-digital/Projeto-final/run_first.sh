#!/bin/bash
xrun -64bit -sv -timescale 1ns/1ps -access +rwc \
     ./src/codificador_manchester.sv ./tb/tb_codificador.sv -top tb -l xrun.log -gui