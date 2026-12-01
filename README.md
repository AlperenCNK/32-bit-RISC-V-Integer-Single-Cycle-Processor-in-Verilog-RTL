# 32-bit RISC-V Single-Cycle Processor – Verilog

A 32-bit RISC-V single-cycle processor implemented using Verilog HDL. The project focuses on designing a processor datapath and control logic, integrating fundamental CPU components, and understanding how instructions are fetched, decoded, and executed.

## Architecture & Features

- **32-bit Architecture:** Designed around a 32-bit processor datapath.
- **Single-Cycle Execution:** Each instruction is designed to complete its execution within a single clock cycle.
- **Program Counter (PC):** Manages instruction sequencing and determines the address of the next instruction.
- **Control Unit:** Decodes instruction fields and generates control signals required for processor operation.
- **Register File:** Provides storage and access to processor registers for instruction execution.
- **ALU:** Performs arithmetic and logical operations based on control signals.
- **Datapath Design:** Integrates the ALU, Register File, Control Unit, and other components to establish the instruction execution flow.

## Instruction Execution Flow

The processor follows the fundamental instruction execution stages:

1. **Instruction Fetch:** Retrieves the instruction using the Program Counter.
2. **Instruction Decode:** Decodes the instruction and determines the required operation.
3. **Operand Read:** Reads the required source registers from the Register File.
4. **Execution:** Performs arithmetic or logical operations through the ALU.
5. **Write Back:** Writes the execution result back to the destination register when required.

## Project Structure

```text
├── rtl/          # Verilog design files
└── README.md
```

## Tools & Technologies

- Verilog HDL
- Digital Logic Design
- RISC-V ISA
- Processor Architecture
- RTL Design

---

# Türkçe

Verilog HDL kullanılarak tasarlanmış 32-bit RISC-V Single-Cycle işlemci projesidir. Projenin temel amacı, bir işlemcinin temel mimari bileşenlerini RTL seviyesinde tasarlamak, bu bileşenleri entegre etmek ve komut yürütme sürecini gerçekleştirmektir.

## Mimari ve Özellikler

- **32-bit Mimari:** 32-bit veri yolu üzerine kurulu işlemci tasarımı.
- **Single-Cycle Execution:** Her komutun tek bir clock çevriminde tamamlanmasını hedefleyen mimari.
- **Program Counter (PC):** Komut adreslerini ve bir sonraki komutun seçimini yönetir.
- **Control Unit:** Komutları çözümler ve işlemci bileşenlerini yöneten kontrol sinyallerini üretir.
- **Register File:** İşlemci register'larının okunmasını ve sonuçların saklanmasını sağlar.
- **ALU:** Aritmetik ve mantıksal işlemleri gerçekleştirir.
- **Datapath Design:** İşlemcinin temel bileşenlerini bir araya getirerek komut yürütme veri yolunu oluşturur.

## Komut Yürütme Süreci

İşlemci temel olarak şu aşamaları takip eder:

1. **Instruction Fetch:** Program Counter aracılığıyla komutun alınması.
2. **Instruction Decode:** Komutun çözümlenmesi ve yapılacak işlemin belirlenmesi.
3. **Operand Read:** Gerekli kaynak register'ların okunması.
4. **Execution:** ALU üzerinden aritmetik veya mantıksal işlemin gerçekleştirilmesi.
5. **Write Back:** İşlem sonucunun hedef register'a yazılması.

---

**Author:** Alperen Çınkı
