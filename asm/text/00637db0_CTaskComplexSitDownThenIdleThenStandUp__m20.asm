.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskSimpleSitIdle__ctor:near
extern _ZN21CTaskSimpleStandStillC2Eibbf:near
extern _ZN5CTasknwEj:near
extern _eh_handler_637db0:near
extern sub_631550:near
public CTaskComplexSitDownThenIdleThenStandUp__m20
public loc_637df0
public loc_637e21
public loc_637e60
public loc_637e7d
public loc_637ea5
public loc_637eba
public loc_637ed9
public loc_637f08
public loc_637f0e
public loc_637f1e
public def_637DE9
public jpt_637DE9
public loc_637f4c
.text segment byte public use32 'CODE'
CTaskComplexSitDownThenIdleThenStandUp__m20:
push -1
push offset _eh_handler_637db0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push edi
xor edi, edi
call dword ptr [eax + 010h]
add eax, 0FFFFFF35h
cmp eax, 013h
db 0Fh,087h,03Eh,01h,00h,00h ; ja 0x637f20
db 0Fh,0B6h,088h ; movzx ecx, byte ptr [eax + 0x637f4c]
dd offset loc_637f4c
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x637f38]
dd offset jpt_637DE9
loc_637df0:
mov al, byte ptr [esi + 010h]
test al, al
je short loc_637e60
mov al, byte ptr [esi + 012h]
test al, al
je short loc_637e21
mov al, byte ptr [esi + 011h]
test al, al
je near ptr loc_637eba
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 8], eax
mov dword ptr [esp + 014h], 1
jmp short loc_637e7d
loc_637e21:
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 8], eax
test eax, eax
mov dword ptr [esp + 014h], 3
je short loc_637ea5
push 041000000h
push 0
push 0
push 064h
mov ecx, eax
call near ptr _ZN21CTaskSimpleStandStillC2Eibbf
pop edi
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
loc_637e60:
mov al, byte ptr [esi + 011h]
test al, al
je short loc_637eba
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 8], eax
mov dword ptr [esp + 014h], 5
loc_637e7d:
test eax, eax
je short loc_637ea5
mov ecx, dword ptr [esi + 0Ch]
xor edx, edx
mov dl, byte ptr [esi + 010h]
push edx
push ecx
mov ecx, eax
call near ptr CTaskSimpleSitIdle__ctor
pop edi
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
loc_637ea5:
pop edi
xor eax, eax
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
loc_637eba:
push 0DCh
mov ecx, esi
call near ptr sub_631550
pop edi
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
loc_637ed9:
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 8], eax
test eax, eax
mov dword ptr [esp + 014h], 8
je short loc_637f08
mov ecx, dword ptr [esi + 0Ch]
xor edx, edx
mov dl, byte ptr [esi + 010h]
push edx
push ecx
mov ecx, eax
call near ptr CTaskSimpleSitIdle__ctor
mov edi, eax
jmp short def_637DE9
loc_637f08:
xor eax, eax
mov edi, eax
jmp short def_637DE9
loc_637f0e:
push 0DEh
mov ecx, esi
call near ptr sub_631550
mov edi, eax
jmp short def_637DE9
loc_637f1e:
xor edi, edi
def_637DE9:
mov ecx, dword ptr [esp + 0Ch]
mov eax, edi
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
db 08Dh,049h,00h ; lea ecx, [ecx]
jpt_637DE9:
dd offset loc_637df0
dd offset loc_637ed9
dd offset loc_637f0e
dd offset loc_637f1e
dd offset def_637DE9
loc_637f4c:
db 00h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,01h,02h,03h
.text ends
end
