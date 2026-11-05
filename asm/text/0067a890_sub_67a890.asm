.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CColSphere3SetEfRK7CVectorhhh:near
extern _ZN16CTaskSimpleClimb16ms_ClimbColModelE:byte
extern _ZN16CTaskSimpleClimb16ms_VaultColModelE:byte
extern _ZN16CTaskSimpleClimb18ms_StandupColModelE:byte
extern _ZN16CTaskSimpleClimb19ms_FindEdgeColModelE:byte
extern _ZN4CBox3SetERK7CVectorS2_:near
extern _ZN7CSphere3SetEfRK7CVector:near
extern _ZN9CColModel12AllocateDataEiiiiib:near
extern unk_c19530:byte
extern unk_c19540:byte
extern unk_c19544:byte
extern unk_c19560:byte
extern unk_c19570:byte
extern unk_c19574:byte
extern unk_c19590:byte
extern unk_c195a0:byte
extern unk_c195a4:byte
extern unk_c195c0:byte
extern unk_c195d0:byte
extern unk_c195d4:byte
public sub_67a890
.text segment byte public use32 'CODE'
sub_67a890:
sub esp, 018h
push ebx
push esi
xor ebx, ebx
push ebx
push ebx
push ebx
push ebx
push ebx
push 016h
mov ecx, offset _ZN16CTaskSimpleClimb16ms_ClimbColModelE
call near ptr _ZN9CColModel12AllocateDataEiiiiib
mov esi, dword ptr ds:[unk_c19544]
mov ecx, dword ptr [esi + 8]
push 0FFh
push ebx
push ebx
lea eax, [esp + 014h]
push eax
push 03ECCCCCDh
mov dword ptr [esp + 01Ch], ebx
mov dword ptr [esp + 020h], 0BD75C28Fh
mov dword ptr [esp + 024h], 03F99999Ah
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
push 0FFh
push 1
push 1
lea ecx, [esp + 014h]
push ecx
mov ecx, dword ptr [esi + 8]
push 03ECCCCCDh
add ecx, 014h
mov dword ptr [esp + 01Ch], ebx
mov dword ptr [esp + 020h], 0BD75C28Fh
mov dword ptr [esp + 024h], 03FD9999Ah
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
mov ecx, dword ptr [esi + 8]
push 0FFh
push 2
push 2
lea edx, [esp + 014h]
push edx
push 03ECCCCCDh
add ecx, 028h
mov dword ptr [esp + 01Ch], ebx
mov dword ptr [esp + 020h], 0BD75C28Fh
mov dword ptr [esp + 024h], 0400CCCCDh
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
mov ecx, dword ptr [esi + 8]
push 0FFh
push 3
push 3
lea eax, [esp + 014h]
push eax
push 03ECCCCCDh
add ecx, 03Ch
mov dword ptr [esp + 01Ch], ebx
mov dword ptr [esp + 020h], 0BD75C28Fh
mov dword ptr [esp + 024h], 040200000h
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
push 0FFh
push 4
push 4
lea ecx, [esp + 014h]
push ecx
mov ecx, dword ptr [esi + 8]
push 03ECCCCCDh
add ecx, 050h
mov dword ptr [esp + 01Ch], ebx
mov dword ptr [esp + 020h], 03F000000h
mov dword ptr [esp + 024h], 04039999Ah
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
mov ecx, dword ptr [esi + 8]
push 0FFh
push 5
push 5
lea edx, [esp + 014h]
push edx
mov dword ptr [esp + 018h], ebx
mov dword ptr [esp + 01Ch], 03F000000h
mov dword ptr [esp + 020h], 04019999Ah
push 03ECCCCCDh
add ecx, 064h
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
mov ecx, dword ptr [esi + 8]
push 0FFh
push 6
push 6
lea eax, [esp + 014h]
push eax
push 03ECCCCCDh
add ecx, 078h
mov dword ptr [esp + 01Ch], ebx
mov dword ptr [esp + 020h], 03F000000h
mov dword ptr [esp + 024h], 03FF33333h
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
push 0FFh
push 7
push 7
lea ecx, [esp + 014h]
push ecx
mov ecx, dword ptr [esi + 8]
push 03ECCCCCDh
add ecx, 08Ch
mov dword ptr [esp + 01Ch], ebx
mov dword ptr [esp + 020h], 03F000000h
mov dword ptr [esp + 024h], 03FB33333h
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
mov ecx, dword ptr [esi + 8]
push 0FFh
push 8
push 8
lea edx, [esp + 014h]
push edx
push 03ECCCCCDh
add ecx, 0A0h
mov dword ptr [esp + 01Ch], ebx
mov dword ptr [esp + 020h], 03F000000h
mov dword ptr [esp + 024h], 03F666666h
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
mov ecx, dword ptr [esi + 8]
push 0FFh
push 9
push 9
lea eax, [esp + 014h]
push eax
push 03ECCCCCDh
add ecx, 0B4h
mov dword ptr [esp + 01Ch], ebx
mov dword ptr [esp + 020h], 03F000000h
mov dword ptr [esp + 024h], 03ECCCCCDh
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
push 0FFh
push 0Ah
push 0Ah
lea ecx, [esp + 014h]
push ecx
mov ecx, dword ptr [esi + 8]
push 03ECCCCCDh
add ecx, 0C8h
mov dword ptr [esp + 01Ch], ebx
mov dword ptr [esp + 020h], 03F800000h
mov dword ptr [esp + 024h], 04039999Ah
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
mov ecx, dword ptr [esi + 8]
push 0FFh
push 0Bh
push 0Bh
lea edx, [esp + 014h]
push edx
push 03ECCCCCDh
add ecx, 0DCh
mov dword ptr [esp + 01Ch], ebx
mov dword ptr [esp + 020h], 03F800000h
mov dword ptr [esp + 024h], 04019999Ah
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
push 0FFh
push 0Ch
mov dword ptr [esp + 010h], ebx
mov dword ptr [esp + 014h], 03F800000h
mov dword ptr [esp + 018h], 03FF33333h
push 0Ch
lea eax, [esp + 014h]
mov ecx, dword ptr [esi + 8]
push eax
push 03ECCCCCDh
add ecx, 0F0h
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
push 0FFh
push 0Dh
push 0Dh
lea ecx, [esp + 014h]
push ecx
mov ecx, dword ptr [esi + 8]
push 03ECCCCCDh
add ecx, 0104h
mov dword ptr [esp + 01Ch], ebx
mov dword ptr [esp + 020h], 03F800000h
mov dword ptr [esp + 024h], 03FB33333h
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
mov ecx, dword ptr [esi + 8]
push 0FFh
push 0Eh
push 0Eh
lea edx, [esp + 014h]
push edx
push 03ECCCCCDh
add ecx, 0118h
mov dword ptr [esp + 01Ch], ebx
mov dword ptr [esp + 020h], 03F800000h
mov dword ptr [esp + 024h], 03F666666h
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
mov ecx, dword ptr [esi + 8]
push 0FFh
push 0Fh
push 0Fh
lea eax, [esp + 014h]
push eax
push 03ECCCCCDh
add ecx, 012Ch
mov dword ptr [esp + 01Ch], ebx
mov dword ptr [esp + 020h], 03F800000h
mov dword ptr [esp + 024h], 03ECCCCCDh
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
push 0FFh
push 010h
push 010h
lea ecx, [esp + 014h]
push ecx
mov ecx, dword ptr [esi + 8]
push 03ECCCCCDh
add ecx, 0140h
mov dword ptr [esp + 01Ch], ebx
mov dword ptr [esp + 020h], 03FC00000h
mov dword ptr [esp + 024h], 04039999Ah
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
mov ecx, dword ptr [esi + 8]
push 0FFh
push 011h
push 011h
lea edx, [esp + 014h]
push edx
push 03ECCCCCDh
add ecx, 0154h
mov dword ptr [esp + 01Ch], ebx
mov dword ptr [esp + 020h], 03FC00000h
mov dword ptr [esp + 024h], 04019999Ah
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
mov ecx, dword ptr [esi + 8]
push 0FFh
push 012h
push 012h
lea eax, [esp + 014h]
push eax
push 03ECCCCCDh
add ecx, 0168h
mov dword ptr [esp + 01Ch], ebx
mov dword ptr [esp + 020h], 03FC00000h
mov dword ptr [esp + 024h], 03FF33333h
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
mov dword ptr [esp + 8], ebx
mov dword ptr [esp + 0Ch], 03FC00000h
mov dword ptr [esp + 010h], 03FB33333h
push 0FFh
push 013h
push 013h
lea ecx, [esp + 014h]
push ecx
mov ecx, dword ptr [esi + 8]
push 03ECCCCCDh
add ecx, 017Ch
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
mov ecx, dword ptr [esi + 8]
push 0FFh
push 014h
push 014h
lea edx, [esp + 014h]
push edx
push 03ECCCCCDh
add ecx, 0190h
mov dword ptr [esp + 01Ch], ebx
mov dword ptr [esp + 020h], 03FC00000h
mov dword ptr [esp + 024h], 03F666666h
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
mov ecx, dword ptr [esi + 8]
push 0FFh
push 015h
push 015h
lea eax, [esp + 014h]
push eax
push 03ECCCCCDh
add ecx, 01A4h
mov dword ptr [esp + 01Ch], ebx
mov dword ptr [esp + 020h], 03FC00000h
mov dword ptr [esp + 024h], 03ECCCCCDh
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
lea ecx, [esp + 8]
push ecx
push 0400147AEh
mov ecx, offset unk_c19530
mov dword ptr [esp + 010h], ebx
mov dword ptr [esp + 014h], 03F400000h
mov dword ptr [esp + 018h], 03FD33333h
call near ptr _ZN7CSphere3SetEfRK7CVector
lea edx, [esp + 8]
push edx
lea eax, [esp + 018h]
push eax
mov ecx, offset _ZN16CTaskSimpleClimb16ms_ClimbColModelE
mov dword ptr [esp + 010h], 03ECCCCCDh
mov dword ptr [esp + 014h], 03FF33333h
mov dword ptr [esp + 018h], 040533333h
mov dword ptr [esp + 01Ch], 0BECCCCCDh
mov dword ptr [esp + 020h], 0BEEB851Fh
mov dword ptr [esp + 024h], ebx
call near ptr _ZN4CBox3SetERK7CVectorS2_
push ebx
push ebx
push ebx
push ebx
push ebx
push 7
mov ecx, offset _ZN16CTaskSimpleClimb18ms_StandupColModelE
mov byte ptr ds:[unk_c19540], bl
call near ptr _ZN9CColModel12AllocateDataEiiiiib
mov esi, dword ptr ds:[unk_c19574]
push 0FFh
push ebx
push ebx
lea ecx, [esp + 020h]
push ecx
mov ecx, dword ptr [esi + 8]
push 03EB33333h
mov dword ptr [esp + 028h], ebx
mov dword ptr [esp + 02Ch], 03F19999Ah
mov dword ptr [esp + 030h], 03FE00000h
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
push 0FFh
push 1
push 1
lea edx, [esp + 020h]
mov dword ptr [esp + 020h], ebx
mov dword ptr [esp + 024h], 03F19999Ah
mov dword ptr [esp + 028h], 03FA66666h
push edx
mov ecx, dword ptr [esi + 8]
push 03EB33333h
add ecx, 014h
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
mov ecx, dword ptr [esi + 8]
push 0FFh
push 2
push 2
lea eax, [esp + 020h]
push eax
push 03EB33333h
add ecx, 028h
mov dword ptr [esp + 028h], ebx
mov dword ptr [esp + 02Ch], 03F19999Ah
mov dword ptr [esp + 030h], 03F59999Ah
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
push 0FFh
push 3
push 3
lea ecx, [esp + 020h]
push ecx
mov ecx, dword ptr [esi + 8]
push 03EB33333h
add ecx, 03Ch
mov dword ptr [esp + 028h], ebx
mov dword ptr [esp + 02Ch], 03E99999Ah
mov dword ptr [esp + 030h], 03F266666h
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
mov ecx, dword ptr [esi + 8]
push 0FFh
push 4
push 4
lea edx, [esp + 020h]
push edx
push 03EB33333h
add ecx, 050h
mov dword ptr [esp + 028h], ebx
mov dword ptr [esp + 02Ch], ebx
mov dword ptr [esp + 030h], 03F000000h
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
mov ecx, dword ptr [esi + 8]
push 0FFh
push 5
push 5
lea eax, [esp + 020h]
push eax
push 03EB33333h
add ecx, 064h
mov dword ptr [esp + 028h], ebx
mov dword ptr [esp + 02Ch], ebx
mov dword ptr [esp + 030h], 03DCCCCCDh
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
push 0FFh
push 6
push 6
lea ecx, [esp + 020h]
push ecx
mov ecx, dword ptr [esi + 8]
push 03EB33333h
add ecx, 078h
mov dword ptr [esp + 028h], ebx
mov dword ptr [esp + 02Ch], ebx
mov dword ptr [esp + 030h], 0BE99999Ah
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
lea edx, [esp + 014h]
push edx
push 03FC00000h
mov ecx, offset unk_c19560
mov dword ptr [esp + 01Ch], ebx
mov dword ptr [esp + 020h], 03E99999Ah
mov dword ptr [esp + 024h], 03F333333h
call near ptr _ZN7CSphere3SetEfRK7CVector
lea eax, [esp + 014h]
mov dword ptr [esp + 014h], 03EB33333h
mov dword ptr [esp + 018h], 03F733333h
mov dword ptr [esp + 01Ch], 040066666h
mov dword ptr [esp + 8], 0BEB33333h
mov dword ptr [esp + 0Ch], 0BEB33333h
mov dword ptr [esp + 010h], 0BF266666h
push eax
lea ecx, [esp + 0Ch]
push ecx
mov ecx, offset _ZN16CTaskSimpleClimb18ms_StandupColModelE
call near ptr _ZN4CBox3SetERK7CVectorS2_
push ebx
push ebx
push ebx
push ebx
push ebx
push 6
mov ecx, offset _ZN16CTaskSimpleClimb16ms_VaultColModelE
mov byte ptr ds:[unk_c19570], bl
call near ptr _ZN9CColModel12AllocateDataEiiiiib
mov esi, dword ptr ds:[unk_c195a4]
mov ecx, dword ptr [esi + 8]
push 0FFh
push ebx
push ebx
lea edx, [esp + 020h]
push edx
push 03E99999Ah
mov dword ptr [esp + 028h], ebx
mov dword ptr [esp + 02Ch], 03F8CCCCDh
mov dword ptr [esp + 030h], 0BE4CCCCDh
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
mov ecx, dword ptr [esi + 8]
push 0FFh
push 1
push 1
lea eax, [esp + 020h]
push eax
push 03E99999Ah
add ecx, 014h
mov dword ptr [esp + 028h], ebx
mov dword ptr [esp + 02Ch], 03F8CCCCDh
mov dword ptr [esp + 030h], 03E4CCCCDh
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
push 0FFh
push 2
push 2
lea ecx, [esp + 020h]
push ecx
mov ecx, dword ptr [esi + 8]
push 03E99999Ah
add ecx, 028h
mov dword ptr [esp + 028h], ebx
mov dword ptr [esp + 02Ch], 03F8CCCCDh
mov dword ptr [esp + 030h], 03F19999Ah
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
mov ecx, dword ptr [esi + 8]
push 0FFh
push 3
push 3
lea edx, [esp + 020h]
push edx
push 03E99999Ah
add ecx, 03Ch
mov dword ptr [esp + 028h], ebx
mov dword ptr [esp + 02Ch], 03F333333h
mov dword ptr [esp + 030h], 03F19999Ah
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
mov ecx, dword ptr [esi + 8]
push 0FFh
push 4
push 4
lea eax, [esp + 020h]
push eax
push 03E99999Ah
add ecx, 050h
mov dword ptr [esp + 028h], ebx
mov dword ptr [esp + 02Ch], 03EB33333h
mov dword ptr [esp + 030h], 03F19999Ah
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
push 0FFh
push 5
push 5
lea ecx, [esp + 020h]
push ecx
mov dword ptr [esp + 024h], ebx
mov dword ptr [esp + 028h], ebx
mov dword ptr [esp + 02Ch], 03F19999Ah
push 03E99999Ah
mov ecx, dword ptr [esi + 8]
add ecx, 064h
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
lea edx, [esp + 014h]
push edx
push 03F933333h
mov ecx, offset unk_c19590
mov dword ptr [esp + 01Ch], ebx
mov dword ptr [esp + 020h], 03F000000h
mov dword ptr [esp + 024h], 03DCCCCCDh
call near ptr _ZN7CSphere3SetEfRK7CVector
lea eax, [esp + 014h]
push eax
lea ecx, [esp + 0Ch]
push ecx
mov ecx, offset _ZN16CTaskSimpleClimb16ms_VaultColModelE
mov dword ptr [esp + 01Ch], 03EB33333h
mov dword ptr [esp + 020h], 03FA66666h
mov dword ptr [esp + 024h], 03F59999Ah
mov dword ptr [esp + 010h], 0BEB33333h
mov dword ptr [esp + 014h], 0BEB33333h
mov dword ptr [esp + 018h], 0BF19999Ah
call near ptr _ZN4CBox3SetERK7CVectorS2_
push ebx
push ebx
push ebx
push ebx
push ebx
push 010h
mov ecx, offset _ZN16CTaskSimpleClimb19ms_FindEdgeColModelE
mov byte ptr ds:[unk_c195a0], bl
call near ptr _ZN9CColModel12AllocateDataEiiiiib
mov esi, dword ptr ds:[unk_c195d4]
mov ecx, dword ptr [esi + 8]
push 0FFh
push ebx
push ebx
lea edx, [esp + 020h]
push edx
push 03E99999Ah
mov dword ptr [esp + 028h], ebx
mov dword ptr [esp + 02Ch], 0BF000000h
mov dword ptr [esp + 030h], 03F000000h
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
mov ecx, dword ptr [esi + 8]
push 0FFh
push 1
push 1
lea eax, [esp + 020h]
push eax
push 03E99999Ah
add ecx, 014h
mov dword ptr [esp + 028h], ebx
mov dword ptr [esp + 02Ch], 0BF000000h
mov dword ptr [esp + 030h], 03E99999Ah
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
push 0FFh
push 2
push 2
lea ecx, [esp + 020h]
push ecx
mov ecx, dword ptr [esi + 8]
push 03E99999Ah
add ecx, 028h
mov dword ptr [esp + 028h], ebx
mov dword ptr [esp + 02Ch], 0BF000000h
mov dword ptr [esp + 030h], 03DCCCCCDh
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
mov ecx, dword ptr [esi + 8]
push 0FFh
push 3
push 3
lea edx, [esp + 020h]
push edx
push 03E99999Ah
add ecx, 03Ch
mov dword ptr [esp + 028h], ebx
mov dword ptr [esp + 02Ch], 0BF000000h
mov dword ptr [esp + 030h], 0BDCCCCCDh
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
mov dword ptr [esp + 014h], ebx
mov ecx, dword ptr [esi + 8]
push 0FFh
push 4
push 4
lea eax, [esp + 020h]
push eax
push 03E99999Ah
add ecx, 050h
mov dword ptr [esp + 02Ch], 0BE99999Ah
mov dword ptr [esp + 030h], 03F000000h
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
push 0FFh
push 5
push 5
lea ecx, [esp + 020h]
push ecx
mov ecx, dword ptr [esi + 8]
push 03E99999Ah
add ecx, 064h
mov dword ptr [esp + 028h], ebx
mov dword ptr [esp + 02Ch], 0BE99999Ah
mov dword ptr [esp + 030h], 03E99999Ah
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
mov ecx, dword ptr [esi + 8]
push 0FFh
push 6
push 6
lea edx, [esp + 020h]
push edx
push 03E99999Ah
add ecx, 078h
mov dword ptr [esp + 028h], ebx
mov dword ptr [esp + 02Ch], 0BE99999Ah
mov dword ptr [esp + 030h], 03DCCCCCDh
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
mov ecx, dword ptr [esi + 8]
push 0FFh
push 7
push 7
lea eax, [esp + 020h]
push eax
push 03E99999Ah
add ecx, 08Ch
mov dword ptr [esp + 028h], ebx
mov dword ptr [esp + 02Ch], 0BE99999Ah
mov dword ptr [esp + 030h], 0BDCCCCCDh
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
push 0FFh
push 8
push 8
lea ecx, [esp + 020h]
push ecx
mov ecx, dword ptr [esi + 8]
push 03E99999Ah
add ecx, 0A0h
mov dword ptr [esp + 028h], ebx
mov dword ptr [esp + 02Ch], 0BDCCCCCDh
mov dword ptr [esp + 030h], 03F000000h
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
mov ecx, dword ptr [esi + 8]
push 0FFh
push 9
push 9
lea edx, [esp + 020h]
push edx
push 03E99999Ah
add ecx, 0B4h
mov dword ptr [esp + 028h], ebx
mov dword ptr [esp + 02Ch], 0BDCCCCCDh
mov dword ptr [esp + 030h], 03E99999Ah
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
mov ecx, dword ptr [esi + 8]
push 0FFh
push 0Ah
push 0Ah
lea eax, [esp + 020h]
push eax
mov dword ptr [esp + 024h], ebx
mov dword ptr [esp + 028h], 0BDCCCCCDh
mov dword ptr [esp + 02Ch], 03DCCCCCDh
push 03E99999Ah
add ecx, 0C8h
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
push 0FFh
push 0Bh
push 0Bh
lea ecx, [esp + 020h]
push ecx
mov ecx, dword ptr [esi + 8]
push 03E99999Ah
add ecx, 0DCh
mov dword ptr [esp + 028h], ebx
mov dword ptr [esp + 02Ch], 0BDCCCCCDh
mov dword ptr [esp + 030h], 0BDCCCCCDh
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
mov ecx, dword ptr [esi + 8]
push 0FFh
push 0Ch
push 0Ch
lea edx, [esp + 020h]
push edx
push 03E99999Ah
add ecx, 0F0h
mov dword ptr [esp + 028h], ebx
mov dword ptr [esp + 02Ch], 03DCCCCCDh
mov dword ptr [esp + 030h], 03F000000h
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
mov ecx, dword ptr [esi + 8]
push 0FFh
push 0Dh
push 0Dh
lea eax, [esp + 020h]
push eax
push 03E99999Ah
add ecx, 0104h
mov dword ptr [esp + 028h], ebx
mov dword ptr [esp + 02Ch], 03DCCCCCDh
mov dword ptr [esp + 030h], 03E99999Ah
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
push 0FFh
push 0Eh
push 0Eh
lea ecx, [esp + 020h]
push ecx
mov ecx, dword ptr [esi + 8]
push 03E99999Ah
add ecx, 0118h
mov dword ptr [esp + 028h], ebx
mov dword ptr [esp + 02Ch], 03DCCCCCDh
mov dword ptr [esp + 030h], 03DCCCCCDh
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
mov ecx, dword ptr [esi + 8]
push 0FFh
push 0Fh
push 0Fh
lea edx, [esp + 020h]
push edx
push 03E99999Ah
add ecx, 012Ch
mov dword ptr [esp + 028h], ebx
mov dword ptr [esp + 02Ch], 03DCCCCCDh
mov dword ptr [esp + 030h], 0BDCCCCCDh
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
lea eax, [esp + 014h]
push eax
push 03F666666h
mov ecx, offset unk_c195c0
mov dword ptr [esp + 01Ch], ebx
mov dword ptr [esp + 020h], 0BE4CCCCDh
mov dword ptr [esp + 024h], 03E4CCCCDh
call near ptr _ZN7CSphere3SetEfRK7CVector
lea ecx, [esp + 014h]
push ecx
lea edx, [esp + 0Ch]
mov dword ptr [esp + 018h], 03E99999Ah
mov dword ptr [esp + 01Ch], 03ECCCCCDh
mov dword ptr [esp + 020h], 03F4CCCCDh
mov dword ptr [esp + 0Ch], 0BE99999Ah
mov dword ptr [esp + 010h], 0BF4CCCCDh
mov dword ptr [esp + 014h], 0BECCCCCDh
push edx
mov ecx, offset _ZN16CTaskSimpleClimb19ms_FindEdgeColModelE
call near ptr _ZN4CBox3SetERK7CVectorS2_
pop esi
mov byte ptr ds:[unk_c195d0], bl
mov al, 1
pop ebx
add esp, 018h
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
