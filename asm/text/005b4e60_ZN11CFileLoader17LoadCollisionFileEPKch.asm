.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo12GetModelInfoEPKcPi:near
extern _ZN11CFileLoader18LoadCollisionModelEPhR9CColModelPKc:near
extern _ZN11CFileLoader22LoadCollisionModelVer2EPhjR9CColModelPKc:near
extern _ZN11CFileLoader22LoadCollisionModelVer3EPhjR9CColModelPKc:near
extern _ZN14CBaseModelInfo11SetColModelEP9CColModelb:near
extern _ZN8CFileMgr4ReadEiPci:near
extern _ZN8CFileMgr8OpenFileEPKcS1_:near
extern _ZN8CFileMgr9CloseFileEi:near
extern _ZN9CColModelC2Ev:near
extern _ZN9CColModelnwEj:near
extern _colfileReadBuffer:byte
extern _eh_handler_5b4e60:near
extern mode:byte
public _ZN11CFileLoader17LoadCollisionFileEPKch
public loc_5b4eb0
public loc_5b4ecd
public loc_5b4ed4
public loc_5b4ed9
public loc_5b4f2c
public loc_5b4f4f
public loc_5b4f51
public loc_5b4f63
public loc_5b4f8d
public loc_5b4faa
public loc_5b4fbd
public loc_5b4fc4
public loc_5b4fdf
.text segment byte public use32 'CODE'
_ZN11CFileLoader17LoadCollisionFileEPKch:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_5b4e60
push eax
mov eax, dword ptr [esp + 010h]
mov dword ptr fs:[0], esp
sub esp, 024h
push ebp
push offset mode
push eax
call near ptr _ZN8CFileMgr8OpenFileEPKcS1_
push 8
lea ecx, [esp + 014h]
mov ebp, eax
push ecx
push ebp
call near ptr _ZN8CFileMgr4ReadEiPci
add esp, 014h
test eax, eax
je near ptr loc_5b4fdf
push ebx
mov ebx, dword ptr [esp + 8]
push esi
push edi
mov edi, dword ptr [esp + 010h]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5b4eb0:
mov eax, dword ptr [esp + 014h]
cmp eax, 0324C4F43h
je short loc_5b4ed4
cmp eax, 0334C4F43h
je short loc_5b4ecd
cmp eax, 04C4C4F43h
jne short loc_5b4ed9
xor ebx, ebx
jmp short loc_5b4ed9
loc_5b4ecd:
mov ebx, 2
jmp short loc_5b4ed9
loc_5b4ed4:
mov ebx, 1
loc_5b4ed9:
push 018h
lea edx, [esp + 020h]
push edx
push ebp
call near ptr _ZN8CFileMgr4ReadEiPci
mov eax, dword ptr [esp + 024h]
add eax, -018h
push eax
push offset _colfileReadBuffer
push ebp
call near ptr _ZN8CFileMgr4ReadEiPci
lea ecx, [esp + 034h]
push 0
push ecx
call near ptr _ZN10CModelInfo12GetModelInfoEPKcPi
mov esi, eax
add esp, 020h
test esi, esi
je near ptr loc_5b4fc4
mov dl, byte ptr [esi + 012h]
shr dl, 7
test dl, 1
je near ptr loc_5b4fc4
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_5b4f2c
mov edi, eax
jmp short loc_5b4f63
loc_5b4f2c:
push 030h
call near ptr _ZN9CColModelnwEj
add esp, 4
mov dword ptr [esp + 010h], eax
test eax, eax
mov dword ptr [esp + 03Ch], 0
je short loc_5b4f4f
mov ecx, eax
call near ptr _ZN9CColModelC2Ev
jmp short loc_5b4f51
loc_5b4f4f:
xor eax, eax
loc_5b4f51:
push 1
push eax
mov ecx, esi
mov dword ptr [esp + 044h], 0FFFFFFFFh
call near ptr _ZN14CBaseModelInfo11SetColModelEP9CColModelb
loc_5b4f63:
mov eax, ebx
sub eax, 0
je short loc_5b4faa
dec eax
je short loc_5b4f8d
dec eax
jne short loc_5b4fbd
mov ecx, dword ptr [esp + 018h]
lea eax, [esp + 01Ch]
push eax
push edi
add ecx, -018h
push ecx
push offset _colfileReadBuffer
call near ptr _ZN11CFileLoader22LoadCollisionModelVer3EPhjR9CColModelPKc
add esp, 010h
jmp short loc_5b4fbd
loc_5b4f8d:
mov eax, dword ptr [esp + 018h]
lea edx, [esp + 01Ch]
push edx
push edi
add eax, -018h
push eax
push offset _colfileReadBuffer
call near ptr _ZN11CFileLoader22LoadCollisionModelVer2EPhjR9CColModelPKc
add esp, 010h
jmp short loc_5b4fbd
loc_5b4faa:
lea ecx, [esp + 01Ch]
push ecx
push edi
push offset _colfileReadBuffer
call near ptr _ZN11CFileLoader18LoadCollisionModelEPhR9CColModelPKc
add esp, 0Ch
loc_5b4fbd:
mov dl, byte ptr [esp + 048h]
mov byte ptr [edi + 028h], dl
loc_5b4fc4:
push 8
lea eax, [esp + 018h]
push eax
push ebp
call near ptr _ZN8CFileMgr4ReadEiPci
add esp, 0Ch
test eax, eax
jne near ptr loc_5b4eb0
pop edi
pop esi
pop ebx
loc_5b4fdf:
push ebp
call near ptr _ZN8CFileMgr9CloseFileEi
mov ecx, dword ptr [esp + 02Ch]
add esp, 4
pop ebp
mov dword ptr fs:[0], ecx
add esp, 030h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
