.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN21CTaskSimpleStandStillC2Eibbf:near
extern _ZN5CTasknwEj:near
extern _eh_handler_622900:near
public CTask_86DA98__m24
public loc_622968
.text segment byte public use32 'CODE'
CTask_86DA98__m24:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_622900
push eax
mov eax, dword ptr [esp + 010h]
mov dword ptr fs:[0], esp
mov ecx, dword ptr [eax + 046Ch]
or ecx, 0200000h
push 020h
mov dword ptr [eax + 046Ch], ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 010h], eax
test eax, eax
mov dword ptr [esp + 8], 0
je short loc_622968
push 041000000h
push 0
push 1
push 0
mov ecx, eax
call near ptr _ZN21CTaskSimpleStandStillC2Eibbf
db 08Bh,04Ch,024h,00h ; mov ecx, dword ptr [esp]
mov dword ptr fs:[0], ecx
add esp, 0Ch
ret 4
loc_622968:
db 08Bh,04Ch,024h,00h ; mov ecx, dword ptr [esp]
xor eax, eax
mov dword ptr fs:[0], ecx
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
