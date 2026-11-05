.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwStreamWriteInt32:near
public __rpWriteAtomicRights
public loc_749183
.text segment byte public use32 'CODE'
__rpWriteAtomicRights:
push esi
mov esi, dword ptr [esp + 8]
push edi
mov edi, dword ptr [esp + 014h]
push 4
mov eax, dword ptr [edi + 06Ch]
add eax, 02Ch
push eax
push esi
call near ptr _RwStreamWriteInt32
add esp, 0Ch
test eax, eax
jne short loc_749183
pop edi
pop esi
ret
loc_749183:
mov ecx, dword ptr [edi + 06Ch]
push 4
add ecx, 030h
push ecx
push esi
call near ptr _RwStreamWriteInt32
add esp, 0Ch
neg eax
sbb eax, eax
pop edi
and eax, esi
pop esi
ret
db 090h,090h
.text ends
end
