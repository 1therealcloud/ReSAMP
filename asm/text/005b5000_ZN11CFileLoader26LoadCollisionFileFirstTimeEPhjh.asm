.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo12GetModelInfoEPKcPi:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN11CFileLoader18LoadCollisionModelEPhR9CColModelPKc:near
extern _ZN11CFileLoader22LoadCollisionModelVer2EPhjR9CColModelPKc:near
extern _ZN11CFileLoader22LoadCollisionModelVer3EPhjR9CColModelPKc:near
extern _ZN14CBaseModelInfo11SetColModelEP9CColModelb:near
extern _ZN7CKeyGen15GetUppercaseKeyEPKc:near
extern _ZN9CColAccel11addCacheColEiRK9CColModel:near
extern _ZN9CColModelC2Ev:near
extern _ZN9CColModelnwEj:near
extern _ZN9CColStore17IncludeModelIndexEii:near
extern _eh_handler_5b5000:near
public _ZN11CFileLoader26LoadCollisionFileFirstTimeEPhjh
public loc_5b5035
public loc_5b5068
public loc_5b5072
public loc_5b507a
public loc_5b50ac
public loc_5b50c8
public loc_5b50e2
public loc_5b50e6
public loc_5b5131
public loc_5b5161
public loc_5b517a
public loc_5b5189
public loc_5b51a8
public loc_5b51c2
.text segment byte public use32 'CODE'
_ZN11CFileLoader26LoadCollisionFileFirstTimeEPhjh:
push -1
push offset _eh_handler_5b5000
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 02Ch
push ebx
mov ebx, dword ptr [esp + 044h]
cmp ebx, 8
push ebp
push esi
push edi
mov dword ptr [esp + 010h], 0
jbe near ptr loc_5b51c2
mov ebp, dword ptr [esp + 04Ch]
loc_5b5035:
mov eax, dword ptr [ebp]
mov ecx, dword ptr [ebp + 4]
add ebp, 8
sub ebx, 8
cmp eax, 0324C4F43h
mov dword ptr [esp + 020h], ecx
je short loc_5b5072
cmp eax, 0334C4F43h
je short loc_5b5068
cmp eax, 04C4C4F43h
jne near ptr loc_5b51c2
mov dword ptr [esp + 050h], 0
jmp short loc_5b507a
loc_5b5068:
mov dword ptr [esp + 050h], 2
jmp short loc_5b507a
loc_5b5072:
mov dword ptr [esp + 050h], 1
loc_5b507a:
mov esi, ebp
mov ecx, 5
lea edi, [esp + 024h]
rep movsd
add ebp, 016h
movsw
movzx eax, word ptr [ebp]
add ebp, 2
sub ebx, 018h
cmp eax, 04E20h
mov dword ptr [esp + 014h], eax
jge short loc_5b50ac
mov edx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov dword ptr [esp + 010h], edx
loc_5b50ac:
mov eax, dword ptr [esp + 010h]
test eax, eax
je short loc_5b50c8
mov esi, dword ptr [eax + 4]
lea eax, [esp + 024h]
push eax
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
add esp, 4
cmp esi, eax
je short loc_5b50e2
loc_5b50c8:
lea ecx, [esp + 014h]
push ecx
lea edx, [esp + 028h]
push edx
call near ptr _ZN10CModelInfo12GetModelInfoEPKcPi
mov edi, eax
add esp, 8
mov dword ptr [esp + 010h], edi
jmp short loc_5b50e6
loc_5b50e2:
mov edi, dword ptr [esp + 010h]
loc_5b50e6:
xor esi, esi
cmp edi, esi
je near ptr loc_5b51a8
mov eax, dword ptr [esp + 014h]
movzx ecx, byte ptr [esp + 054h]
push eax
push ecx
call near ptr _ZN9CColStore17IncludeModelIndexEii
mov dl, byte ptr [edi + 012h]
shr dl, 7
add esp, 8
test dl, 1
je near ptr loc_5b51a8
push 030h
call near ptr _ZN9CColModelnwEj
add esp, 4
mov dword ptr [esp + 018h], eax
cmp eax, esi
mov dword ptr [esp + 044h], esi
je short loc_5b5131
mov ecx, eax
call near ptr _ZN9CColModelC2Ev
mov esi, eax
loc_5b5131:
mov eax, dword ptr [esp + 050h]
sub eax, 0
mov dword ptr [esp + 044h], 0FFFFFFFFh
je short loc_5b517a
dec eax
je short loc_5b5161
dec eax
jne short loc_5b5189
mov ecx, dword ptr [esp + 020h]
lea eax, [esp + 024h]
push eax
push esi
add ecx, -018h
push ecx
push ebp
call near ptr _ZN11CFileLoader22LoadCollisionModelVer3EPhjR9CColModelPKc
add esp, 010h
jmp short loc_5b5189
loc_5b5161:
mov eax, dword ptr [esp + 020h]
lea edx, [esp + 024h]
push edx
push esi
add eax, -018h
push eax
push ebp
call near ptr _ZN11CFileLoader22LoadCollisionModelVer2EPhjR9CColModelPKc
add esp, 010h
jmp short loc_5b5189
loc_5b517a:
lea ecx, [esp + 024h]
push ecx
push esi
push ebp
call near ptr _ZN11CFileLoader18LoadCollisionModelEPhR9CColModelPKc
add esp, 0Ch
loc_5b5189:
mov dl, byte ptr [esp + 054h]
push 1
push esi
mov ecx, edi
mov byte ptr [esi + 028h], dl
call near ptr _ZN14CBaseModelInfo11SetColModelEP9CColModelb
mov eax, dword ptr [esp + 014h]
push esi
push eax
call near ptr _ZN9CColAccel11addCacheColEiRK9CColModel
add esp, 8
loc_5b51a8:
mov eax, dword ptr [esp + 020h]
mov ecx, 018h
sub ecx, eax
add ebx, ecx
cmp ebx, 8
lea ebp, [eax + ebp*1 - 018h]
ja near ptr loc_5b5035
loc_5b51c2:
mov ecx, dword ptr [esp + 03Ch]
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
mov dword ptr fs:[0], ecx
add esp, 038h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
