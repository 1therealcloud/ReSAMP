.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern EmptyNodeAddress:byte
extern _NodeRoutePool__allocate:near
extern _ZN11CPointRoutenwEj:near
extern _ZN12CTaskComplexC2Ev:near
extern __vt__CTask_8700A8:byte
extern _eh_handler_66ea30:near
public CTask_8700A8__constructor
public loc_66eaec
public loc_66eafe
public loc_66eb00
public loc_66eb20
public loc_66eb2d
public loc_66eb2f
.text segment byte public use32 'CODE'
CTask_8700A8__constructor:
push -1
push offset _eh_handler_66ea30
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
push esi
mov esi, ecx
mov dword ptr [esp + 8], esi
call near ptr _ZN12CTaskComplexC2Ev
mov ecx, dword ptr [esp + 020h]
mov dword ptr [esi], offset __vt__CTask_8700A8
mov edx, dword ptr [ecx]
lea eax, [esi + 0Ch]
mov dword ptr [eax], edx
mov edx, dword ptr [ecx + 4]
mov dword ptr [eax + 4], edx
mov ecx, dword ptr [ecx + 8]
mov edx, dword ptr [esp + 01Ch]
mov dword ptr [eax + 8], ecx
mov eax, dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 028h]
mov dword ptr [esi + 01Ch], eax
mov eax, dword ptr [esp + 034h]
mov dword ptr [esi + 018h], edx
mov edx, dword ptr [esp + 02Ch]
mov dword ptr [esi + 020h], ecx
mov dword ptr [esi + 024h], edx
mov word ptr [esi + 028h], 0FFFFh
mov word ptr [esi + 034h], 0FFFFh
mov dword ptr [esi + 03Ch], eax
xor eax, eax
mov al, byte ptr [esp + 038h]
xor ecx, ecx
mov cl, byte ptr [esp + 030h]
xor ebx, ebx
mov dword ptr [esi + 038h], ebx
mov dword ptr [esi + 040h], ebx
mov dword ptr [esi + 044h], ebx
and eax, 1
mov byte ptr [esi + 048h], bl
mov byte ptr [esi + 049h], bl
mov edx, dword ptr [esi + 04Ch]
shl eax, 3
and ecx, 1
or eax, ecx
and edx, 0FFFFFFF6h
or eax, edx
test al, 8
mov dword ptr [esp + 014h], ebx
mov dword ptr [esi + 04Ch], eax
je short loc_66eaec
and eax, 0FFFFFF9Fh
mov dword ptr [esi + 04Ch], eax
mov dword ptr [esi + 050h], ebx
mov dword ptr [esi + 054h], ebx
mov dword ptr [esi + 058h], ebx
mov dword ptr [esi + 05Ch], ebx
loc_66eaec:
push 064h
call near ptr _ZN11CPointRoutenwEj
add esp, 4
cmp eax, ebx
je short loc_66eafe
mov dword ptr [eax], ebx
jmp short loc_66eb00
loc_66eafe:
xor eax, eax
loc_66eb00:
push 024h
mov dword ptr [esi + 030h], eax
call near ptr _NodeRoutePool__allocate
add esp, 4
cmp eax, ebx
je short loc_66eb2d
mov dword ptr [eax], ebx
lea ecx, [eax + 4]
mov edx, 8
jmp short loc_66eb20
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_66eb20:
mov word ptr [ecx], 0FFFFh
add ecx, 4
dec edx
jne short loc_66eb20
jmp short loc_66eb2f
loc_66eb2d:
xor eax, eax
loc_66eb2f:
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr [esi + 02Ch], eax
mov word ptr [esi + 034h], 0FFFFh
mov eax, dword ptr ds:[EmptyNodeAddress]
mov dword ptr [esi + 028h], eax
mov eax, esi
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret 020h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
