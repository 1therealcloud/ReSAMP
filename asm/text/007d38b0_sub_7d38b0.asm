.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern a1_0_6OrEarlier:byte
extern aTheInfoStructAlloc_0:byte
extern aThePngStructAlloca_0:byte
extern sub_7d34f0:near
extern sub_7d3970:near
public sub_7d38b0
.text segment byte public use32 'CODE'
sub_7d38b0:
mov eax, dword ptr [esp + 4]
push offset aThePngStructAlloca_0
mov dword ptr [esp + 8], eax
mov dword ptr [eax + 040h], 0
mov eax, dword ptr [esp + 8]
push eax
call near ptr sub_7d34f0
mov ecx, dword ptr [esp + 0Ch]
push offset aTheInfoStructAlloc_0
mov dword ptr [ecx + 040h], 0
mov edx, dword ptr [esp + 010h]
push edx
call near ptr sub_7d34f0
push 0
lea eax, [esp + 018h]
push offset a1_0_6OrEarlier
push eax
call near ptr sub_7d3970
add esp, 01Ch
ret
db 090h,090h,090h
.text ends
end
