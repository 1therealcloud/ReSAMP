.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPed19SetPedPositionInCarEv:near
public CTask_86EFAC__m20
public loc_648d1e
.text segment byte public use32 'CODE'
CTask_86EFAC__m20:
mov ecx, dword ptr [esp + 4]
mov eax, dword ptr [ecx + 058Ch]
test eax, eax
je short loc_648d1e
mov eax, dword ptr [ecx + 046Ch]
test ah, 1
je short loc_648d1e
call near ptr _ZN4CPed19SetPedPositionInCarEv
loc_648d1e:
mov al, 1
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
