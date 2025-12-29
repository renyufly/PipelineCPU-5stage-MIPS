# 标准指令

## bgtz

- `bgtz` 指令的含义是**当寄存器中的值大于 0 时跳转到标签**所在的位置，也就是说当 $t1>0 也就是运算还没有结束时，每次运行到`bgtz` 指令都会跳转到 `loop` 标签处计算下个 Fibonacci 数。

## blez

- `blez`是小于等于0则跳转。

## jal

- `jal print` 表示跳转到 `print` 处开始输出，并将下一行的地址保存在 `$ra` 寄存器中，使得在调用完成 print 函数后还可以返回到下一行执行结束程序的部分代码。
- 使用 `jr $ra` 再跳转回来

## sw

```assembly
sw   $t2, 0($t0)      # 把t2寄存器存的数以‘字(4字节)’存入t0寄存器中所保存的地址对应的空间【t0中保存的数即地址】
sw   $t2, 4($t0)      # 把t2的数以‘字’存入“t0中保存的地址+4字节后”的地址。 [偏移4是因为前一条已使用从t0中的地址的4个字节]
```

```assembly
#sw 具体用法
sw $t1,($t2)            Store Word : Store $t1 contents into effective memory word address
sw $t1,-100             Store Word : Store $t1 contents into effective memory word address
sw $t1,100              Store Word : Store $t1 contents into effective memory word address
sw $t1,100($t2)         Store Word : Store $t1 contents into effective memory word address
sw $t1,100000           Store Word : Store $t1 contents into effective memory word address
sw $t1,100000($t2)      Store Word : Store $t1 contents into effective memory word address
sw $t1,label            Store Word : Store $t1 contents into memory word at label's address
sw $t1,label($t2)       Store Word : Store $t1 contents into effective memory word address
sw $t1,label+100000     Store Word : Store $t1 contents into effective memory word address
sw $t1,label+100000($t2)Store Word : Store $t1 contents into effective memory word address
```



# 扩展指令

## la   

- [load address] 用于**获取标签**所**指向的地址**。直接**往寄存器载入标签指向的地址**。比如 `la $t0, fibs` 就将 fibs 这个标签对应的地址 0x00000000 存入了 `$t0` 寄存器，用于之后向里面存入 Fibonacci 数。

- `la $t5, size` 和 `lw $t5, 0($t5)` 两行使用 `$t5` 寄存器保存所需要计算的 Fibonacci 数的总个数。首先用 `la` 将 size 的地址载入 `$t5` 中，再用 `lw` 指令从内存中的 `$t5` 所保存的地址 (因为偏移量为 0) 开始读取一个字 (也就是 12) 写入 `$t5` 中。

  ```assembly
  #load address具体用法
  la $t1,($t2)            Load Address : Set $t1 to contents of $t2
  la $t1,-100             Load Address : Set $t1 to 16-bit immediate (sign-extended) 
  la $t1,100              Load Address : Set $t1 to 16-bit immediate (zero-extended) 
  la $t1,100($t2)         Load Address : Set $t1 to sum (of $t2 and 16-bit immediate)
  la $t1,100000           Load Address : Set $t1 to 32-bit immediate
  la $t1,100000($t2)      Load Address : Set $t1 to sum (of $t2 and 32-bit immediate)
  la $t1,label            Load Address : Set $t1 to label's address
  la $t1,label($t2)       Load Address : Set $t1 to sum (of $t2 and label's address)
  la $t1,label+100000     Load Address : Set $t1 to sum (of label's address and 32-bit immediate)
  la $t1,label+100000($t2)Load Address : Set $t1 to sum (of label's address, 32-bit immediate, and $t2)
  ```

## li

- `li` 指令可以直接**往寄存器**中**写入**一个 **32 位**的**立即数**，在这里`li $t2, 1`表示向 `$t2` 这个寄存器中写入了 十进制数1。

## move

- move `$t1`,`$t2`            MOVE : Set `$t1` to contents of `$t2`     把t2寄存器的值移动入t1中。 [将t1设置为t2的内容]

# Directives  (伪指令)

## .align

`.align`      Align next data item on specified byte boundary (0=byte, 1=half, 2=word, 3=double)

## .ascii

`.ascii`      Store the string in the Data segment but do not add null terminator

说明：

- ascii末尾不会自动带上“\0”.

## .asciiz

`.asciiz`     Store the string in the Data segment and add null terminator

格式：[name]: . asciiz “[content]”

说明：

- 以**字节为单位存储字符串**，末尾**以 NULL ("\0")结尾**。

- **这个字符串**在内存数据区的**初始地址保存在标签 name** 中。

- 注意 `.asciiz` 与 `.ascii` 这两条伪指令的区别。

- `.asciiz` 由于是按字节存储，可能会导致之后分配的空间首地址无法字对齐的情况发生，请大家自行思考解决方法。

  ​                 [一般把`.asciiz`伪指令放在整个`.data`段的最后]

- 本例中，声明了两个字符串，一个是输出时需要用到的空格符，一个是输出语句，地址标签分别为 space 和 head。

  ```assembly
  .ascii "string" …
     #在对象文件中按照指定的方法插入数字字符串,该字符串末尾没有NUL字符。该命令一次可以插入多个字符串,字符串之间用","分隔。下面的例子在对象文件中插入3个字节长的字符串。
    .ascii "JNZ"      # 插入3个字节: 0x4A 0x4E 0x5A
  
  .asciz "string" …
      和.ascii相似,只是生成的字符串以NUL(0x00)结尾。下面的例子在对象文件中插入4个字节长的字符串。
    .ascii "JNZ"      # 插入4个字节: 0x4A 0x4E 0x5A 0x00
  ```

## .byte

`.byte`       Store the listed value(s) as 8 bit bytes

## .data

`.data`       Subsequent items stored in Data segment at next available address

​	格式：.data [address]

​	说明：

- **定义程序的数据段**，初始地址为 address，若**无 address 参数，初始地址为设置的默认地址**。

- 需要**用伪指令声明的程序变量需紧跟该指令**。比如该程序中的 fibs, size, space, head 这四个变量。

  ```assembly
  .data 0x00001000
  ```

  

`.double`     Store the listed value(s) as double precision floating point

`.end_macro`  End macro definition.  See .macro

`.eqv`        Substitute second operand for first. First operand is symbol, second operand is expression (like #define)

`.extern`     Declare the listed label and byte length to be a global data field

`.float`      Store the listed value(s) as single precision floating point

`.globl`      Declare the listed label(s) as global to enable referencing from other files

`.half`       Store the listed value(s) as 16 bit halfwords on halfword boundary

`.include`    Insert the contents of the specified file.  Put filename in quotes.

`.kdata`      Subsequent items stored in Kernel Data segment at next available address

`.ktext`      Subsequent items (instructions) stored in Kernel Text segment at next available address

`.macro`      Begin macro definition.  See .end_macro

`.set`        Set assembler variables.  Currently ignored but included for SPIM compatability

## .space

`.space`      Reserve the next specified number of bytes in Data segment

格式：[name]: .space [n]

说明：

- **申请 n 个字节未初始化的内存空间**，类似于其他语言中的数组声明。

- 这段**数据的初始地址保存在标签** **`name` 中**。即标签名为初始地址，类似数组名。

- **name 的地址是由 `.data` 段的初始地址加上前面所申请的数据大小计算得出**的。由于前面申请的空间大小不定，有可能会出现后来申请的空间没有字对齐的情况，从而在使用 `sw`,`lw` 一类指令时出现错误，所以在**申请空间时尽可能让 n 为 4 的倍数**，防止在数据存取过程中出现问题。

- 在本例中，事先申请了 48 个字节也就是 12 个字的内存空间，用来保存我们之后计算出来的 12 个 Fibonacci 数，地址标签为 fibs。

  ```assembly
  fibs: .space 48      #申请的48个字节的空间初始地址保存在fibs。 
  ```

## .text

`.text`       Subsequent items (instructions) stored in Text segment at next available address

格式：.text [address]

说明：

- **定义程序的代码段**，初始地址为 address，若**无 address 参数，初始地址为设置的默认地址**。
- 该**指令后面就是程序代码**。
- 在 MARS 中如果前面没有使用 `.data` 伪指令，可以不使用 `.text` 直接编写程序代码，代码将放置在前面设置的代码段默认地址中，但如果前面使用了 `.data` 伪指令，务必在代码段开始前使用 `.text` 进行标注。

## .word

`.word`       Store the listed value(s) as 32 bit words on word boundary

格式：[name]: .word  [data1],[data2] ….

说明：

- 在内存数据段中**以字为单位**连续**存储数据** data1, data2,… (也就是将 datax 写入对应的 1 个字的空间，注意 .word 和 .space 的区别)
- 这段**数据的初始地址保存在标签 name 中**。计算方式与上面相同。
- 在本例中，把需要计算的 Fibonacci 数的个数保存在了内存数据段，地址标签为 size。

```assembly
size: .word 12       #存储1个字(即4字节)的数据，数据储存为十进制的12，保存在size标签对应的地址处

#注意：
array: .word 0x12121212, 0x23232323, 0x34343434, 0x4, 0x5    # .word与声明int型数组类似。
int array[] = {0x12121212, 0x23232323, 0x34343434, 0x4, 0x5};  
```



#  Syscalls   (系统调用)      

**Introduction**    

   MIPS register contents are not affected by a system call, except for result registers as specified in the table below.    

MIPS 汇编中的**系统调用**。这些系统调用是专门用来实现输入 / 输出，文件读取和终止运行等功能的一些指令，在 Mars 的 Help 文档中同样有详尽的介绍与使用说明。

这些系统调用的模式大都相同，一般都是**为 `$a0` 和 `$v0` 寄存器赋值**，执行 **`syscall`** 指令，然后汇编器就会根据 `$v0` 寄存器中的值进行不同的操作。

**How to use SYSCALL system services**    

Step 1. Load the service number in register `$v0`.
Step 2. Load argument  values, if any, in `$a0`, `$a1`, `$a2`, or `$f12` as specified.
Step 3. Issue  the SYSCALL instruction.
Step 4. Retrieve return values, if any, from   result registers as specified.
**Example: display the value     stored in $t0 on the console**

```assembly
    li  $v0, 1           # service 1 is print integer
    add $a0, $t0, $zero  # load desired value into argument register $a0, using pseudo-op
    syscall
```

```assembly
la $a0, addr
li $v0, 4
syscall
#以$a0寄存器中存储的地址作为要输出字符串在内存中的首地址，根据这个首地址从内存中以字节为单位读取数据，一直读到null也就是“\0”结束，这些读取的数据就是要输出的字符串。
```



### #Table of Available Services 

|                           Service                            | Code in $v0 |                          Arguments                           | Result                                                       |
| :----------------------------------------------------------: | :---------: | :----------------------------------------------------------: | ------------------------------------------------------------ |
|                      **print integer**                       |    **1**    |                  **$a0 = integer to print**                  |                                                              |
|                         print float                          |      2      |                    $f12 = float to print                     |                                                              |
|                         print double                         |      3      |                    $f12 = double to print                    |                                                              |
|                       **print string**                       |    **4**    |     **$a0 = addres**s of null-terminated string to print     |                                                              |
|                       **read integer**                       |    **5**    |                                                              | **$v0 contains integer read**                                |
|                          read float                          |      6      |                                                              | $f0 contains float read                                      |
|                         read double                          |      7      |                                                              | $f0 contains double read                                     |
|                       **read string**                        |    **8**    | `$a0` = address of input buffer .     `$a1` = maximum number of characters to read.                    `$a1`即读取的字符个数n，注意**实际输入字符是n-1个**，因为默认有个‘\0‘ | *See note below table*                                       |
|                 sbrk (allocate heap memory)                  |      9      |              $a0 = number of bytes to allocate               | $v0 contains address of allocated memory                     |
|              **exit** (**terminate execution**)              |   **10**    |                                                              |                                                              |
|                       print character                        |     11      |                   $a0 = character to print                   | *See note below table*                                       |
|                        read character                        |     12      |                                                              | $v0 contains character read                                  |
|                          open file                           |     13      | `$a0` = address of null-terminated string containing filename `$a1` = flags `$a2` = mode | $v0 contains file descriptor (negative if error). *See note below           table* |
|                        read from file                        |     14      | $a0 = file descriptor $a1 = address of input buffer $a2 =   maximum number of characters to read | $v0 contains number of characters read (0 if end-of-file, negative           if error). *See note below table* |
|                        write to file                         |     15      | $a0 = file descriptor $a1 = address of output buffer $a2 =   number of characters to write | $v0 contains number of characters written (negative if error). *See           note below table* |
|                          close file                          |     16      |                    $a0 = file descriptor                     |                                                              |
|                 exit2 (terminate with value)                 |     17      |                   $a0 = termination result                   | *See note below table*                                       |
| *Services 1 through 17 are compatible with the SPIM simulator,           other than Open File (13) as described in the Notes below the table.           Services 30 and higher are exclusive to MARS.* |             |                                                              |                                                              |
|                      time (system time)                      |     30      |                                                              | $a0 = low order 32 bits of system time $a1 = high order 32 bits           of system time. *See note below table* |
|                           MIDI out                           |     31      | $a0 = pitch (0-127) $a1 = duration in milliseconds $a2 =           instrument (0-127) $a3 = volume (0-127) | Generate tone and return immediately. *See note below table* |
|                            sleep                             |     32      |      $a0 = the length of time to sleep in milliseconds.      | Causes the MARS Java thread to sleep for (at least) the specified           number of milliseconds. This timing will not be precise, as the Java           implementation will add some overhead. |
|                     MIDI out synchronous                     |     33      | $a0 = pitch (0-127) $a1 = duration in milliseconds $a2 =           instrument (0-127) $a3 = volume (0-127) | Generate tone and return upon tone completion. *See note below           table* |
|                 print integer in hexadecimal                 |     34      |                    $a0 = integer to print                    | Displayed value is 8 hexadecimal digits, left-padding with zeroes if           necessary. |
|                   print integer in binary                    |     35      |                    $a0 = integer to print                    | Displayed value is 32 bits, left-padding with zeroes if necessary. |
|                  print integer as unsigned                   |     36      |                    $a0 = integer to print                    | Displayed as unsigned decimal value.                         |
|                          (not used)                          |    37-39    |                                                              |                                                              |
|                           set seed                           |     40      | $a0 = i.d. of pseudorandom number generator (any int). $a1 = seed           for corresponding pseudorandom number generator. | No values are returned. Sets the seed of the corresponding           underlying Java pseudorandom number generator (`java.util.Random`).           *See note below table* |
|                          random int                          |     41      |    $a0 = i.d. of pseudorandom number generator (any int).    | $a0 contains the next pseudorandom, uniformly distributed int value           from this random number generator's sequence. *See note below table* |
|                       random int range                       |     42      | $a0 = i.d. of pseudorandom number generator (any int). $a1 =           upper bound of range of returned values. | $a0 contains pseudorandom, uniformly distributed int value in the           range 0 = [int] [upper bound], drawn from this random number           generator's sequence. *See note below table* |
|                         random float                         |     43      |    $a0 = i.d. of pseudorandom number generator (any int).    | $f0 contains the next pseudorandom, uniformly distributed float           value in the range 0.0 = f 1.0 from this random number generator's           sequence. *See note below table* |
|                        random double                         |     44      |    $a0 = i.d. of pseudorandom number generator (any int).    | $f0 contains the next pseudorandom, uniformly distributed double           value in the range 0.0 = f 1.0 from this random number generator's           sequence. *See note below table* |
|                          (not used)                          |    45-49    |                                                              |                                                              |
|                        ConfirmDialog                         |     50      | $a0 = address of null-terminated string that is the message to user | $a0 contains value of user-chosen option 0: Yes 1: No 2:           Cancel |
|                        InputDialogInt                        |     51      | $a0 = address of null-terminated string that is the message to user | $a0 contains int read $a1 contains status value 0: OK status -1:           input data cannot be correctly parsed -2: Cancel was chosen -3:           OK was chosen but no data had been input into field |
|                       InputDialogFloat                       |     52      | $a0 = address of null-terminated string that is the message to user | $f0 contains float read $a1 contains status value 0: OK status -1:           input data cannot be correctly parsed -2: Cancel was chosen -3:           OK was chosen but no data had been input into field |
|                      InputDialogDouble                       |     53      | $a0 = address of null-terminated string that is the message to user | $f0 contains double read $a1 contains status value 0: OK status -1:           input data cannot be correctly parsed -2: Cancel was chosen -3:           OK was chosen but no data had been input into field |
|                      InputDialogString                       |     54      | $a0 = address of null-terminated string that is the message to user $a1           = address of input buffer $a2 = maximum number of characters to           read | *See Service 8 note below table* $a1 contains status value 0:           OK status. Buffer contains the input string. -2: Cancel was           chosen. No change to buffer. -3: OK was chosen but no data had           been input into field. No change to buffer. -4: length of the           input string exceeded the specified maximum. Buffer contains the           maximum allowable input string plus a terminating null. |
|                        MessageDialog                         |     55      | $a0 = address of null-terminated string that is the message to user $a1           = the type of message to be displayed: 0: error message,           indicated by Error icon           1: information message, indicated by Information icon           2: warning message, indicated by Warning icon           3: question message, indicated by Question icon           other: plain message (no icon displayed) | N/A                                                          |
|                       MessageDialogInt                       |     56      | $a0 = address of null-terminated string that is an information-type           message to user $a1 = int value to display in string form after           the first string | N/A                                                          |
|                      MessageDialogFloat                      |     57      | $a0 = address of null-terminated string that is an information-type           message to user $f12 = float value to display in string form           after the first string | N/A                                                          |
|                     MessageDialogDouble                      |     58      | $a0 = address of null-terminated string that is an information-type           message to user $f12 = double value to display in string form           after the first string | N/A                                                          |
|                     MessageDialogString                      |     59      | $a0 = address of null-terminated string that is an information-type           message to user $a1 = address of null-terminated string to           display after the first string | N/A                                                          |

**NOTES: Services numbered 30 and higher are not provided by SPIM**
**Service     8** - Follows semantics of UNIX 'fgets'. **For specified length n, string  can be no longer than n-1**. If less than that, adds newline to end. In either case, then pads with null byte If n = 1, input is ignored and null byte placed at buffer address. If n 1, input is ignored and nothing is     written to the buffer.
**Service 11** - Prints ASCII character     corresponding to contents of low-order byte.
**Service 13** - MARS     implements three flag values: 0 for read-only, 1 for write-only with     create, and 9 for write-only with create and append. It ignores mode. The     returned file descriptor will be negative if the operation failed. The     underlying file I/O implementation uses `java.io.FileInputStream.read()`     to read and `java.io.FileOutputStream.write()` to write. MARS     maintains file descriptors internally and allocates them starting with 3.     File descriptors 0, 1 and 2 are always open for: reading from standard     input, writing to standard output, and writing to standard error,     respectively (new in release 4.3).
**Services 13,14,15** - In MARS     3.7, the result register was changed to $v0 for SPIM compatability. It was     previously $a0 as erroneously printed in Appendix B of *Computer     Organization and Design,*.
**Service 17** - If the MIPS program     is run under control of the MARS graphical interface (GUI), the exit code     in $a0 is ignored.
**Service 30** - System time comes from `java.util.Date.getTime()`     as milliseconds since 1 January 1970.
**Services 31,33** - Simulate     MIDI output through sound card. Details below.
**Services 40-44**     use underlying Java pseudorandom number generators provided by the `java.util.Random`     class. Each stream (identified by $a0 contents) is modeled by a different `Random`     object. There are no default seed values, so use the Set Seed service (40)     if replicated random sequences are desired.     

​          

------

###       Example of File I/O    

​    The sample MIPS program below will open a new file for writing, write text     to it from a memory buffer, then close it. The file will be created in the     directory in which MARS was run.         

```assembly
# Sample MIPS program that writes to a new file.

        .data
fout:   .asciiz "testout.txt"      # filename for output
buffer: .asciiz "The quick brown fox jumps over the lazy dog."
        .text

  # Open (for writing) a file that does not exist
  li   $v0, 13       # system call for open file
  la   $a0, fout     # output file name
  li   $a1, 1        # Open for writing (flags are 0: read, 1: write)
  li   $a2, 0        # mode is ignored
  syscall            # open a file (file descriptor returned in $v0)
  move $s6, $v0      # save the file descriptor 

  # Write to file just opened
  li   $v0, 15       # system call for write to file
  move $a0, $s6      # file descriptor 
  la   $a1, buffer   # address of buffer from which to write
  li   $a2, 44       # hardcoded buffer length
  syscall            # write to file

  # Close the file 
  li   $v0, 16       # system call for close file
  move $a0, $s6      # file descriptor to close
  syscall            # close file
```

​          

------

###       Using SYSCALL system services 31 and 33: MIDI output    

​    These system services are unique to MARS, and provide a means of producing     sound. MIDI output is simulated by your system sound card, and the     simulation is provided by the `javax.sound.midi` package.     

​      Service 31 will generate the tone then immediately return. Service 33       will generate the tone then sleep for the tone's duration before       returning. Thus it essentially combines services 31 and 32.    

​      This service requires four parameters as follows:    

| pitch ($a0)                                              Accepts a positive byte value (0-127) that denotes a pitch as it               would be represented in MIDI                                      Each number is one semitone / half-step in the chromatic scale.                                      0 represents a very low C and 127 represents a very high G (a               standard 88 key piano begins at 9-A and ends at 108-C).                                      If the parameter value is outside this range, it applies a               default value 60 which is the same as middle C on a piano.                                      From middle C, all other pitches in the octave are as follows:                                                                                                                61 = C# or Db                                                        62 = D                                                        63 = D# or Eb                                                        64 = E or Fb                                                                                                                    65 = E# or F                                                        66 = F# or Gb                                                        67 = G                                                        68 = G# or Ab                                                                                                                    69 = A                                                        70 = A# or Bb                                                        71 = B or Cb                                                        72 = B# or C                                                                                                          To produce these pitches in other octaves, add or subtract               multiples of 12. |
| ------------------------------------------------------------ |
| duration in milliseconds ($a1)                                              Accepts a positive integer value that is the length of the tone               in milliseconds.                                      If the parameter value is negative, it applies a default value               of one second (1000 milliseconds). |
| instrument ($a2)                                              Accepts a positive byte value (0-127) that denotes the General               MIDI "patch" used to play the tone.                                      If the parameter is outside this range, it applies a default               value 0 which is an *Acoustic Grand Piano*.                                      General MIDI standardizes the number associated with each               possible instrument (often referred to as *program change*               numbers), however it does not determine how the tone will sound.               This is determined by the synthesizer that is producing the               sound. Thus a *Tuba* (patch 58) on one computer may sound               different than that same patch on another computer.                                      The 128 available patches are divided into instrument families               of 8:                                                                          0-7                                            Piano                                            64-71                                            Reed                                                                    8-15                                            Chromatic Percussion                                            72-79                                            Pipe                                                                    16-23                                            Organ                                            80-87                                            Synth Lead                                                                    24-31                                            Guitar                                            88-95                                            Synth Pad                                                                    32-39                                            Bass                                            96-103                                            Synth Effects                                                                    40-47                                            Strings                                            104-111                                            Ethnic                                                                    48-55                                            Ensemble                                            112-119                                            Percussion                                                                    56-63                                            Brass                                            120-127                                            Sound Effects                                                                        Note that outside of Java, General MIDI usually refers to               patches 1-128. When referring to a list of General MIDI patches,               1 must be subtracted to play the correct patch. For a full list               of General MIDI instruments, see [www.midi.org/about-midi/gm/gm1sound.shtml](http://www.midi.org/).               The General MIDI channel 10 percussion key map is not relevant               to the toneGenerator method because it always defaults to MIDI               channel 1. |
| volume ($a3)                                              Accepts a positive byte value (0-127) where 127 is the loudest               and 0 is silent. This value denotes MIDI velocity which refers               to the initial attack of the tone.                                      If the parameter value is outside this range, it applies a               default value 100.                                      MIDI velocity measures how hard a *note on* (or *note               off*) message is played, perhaps on a MIDI controller like a               keyboard. Most MIDI synthesizers will translate this into volume               on a logarithmic scale in which the difference in amplitude               decreases as the velocity value increases.                                      Note that velocity value on more sophisticated synthesizers can               also affect the timbre of the tone (as most instruments sound               different when they are played louder or softer). |

​    System service 31 was developed and documented by Otterbein student Tony     Brock in July 2007.  

​                                  