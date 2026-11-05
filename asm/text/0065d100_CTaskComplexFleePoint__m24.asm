.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_65b460:near
extern sub_65b820:near
public CTaskComplexFleePoint__m24
public loc_65d12c
.text segment byte public use32 'CODE'
CTaskComplexFleePoint__m24:
mov eax, dword ptr [esp + 4]
push esi
mov esi, ecx
mov ecx, dword ptr [eax + 046Ch]
test ch, 1
je short loc_65d12c
mov ecx, dword ptr [eax + 058Ch]
test ecx, ecx
je short loc_65d12c
push 02CAh
mov ecx, esi
call near ptr sub_65b460
pop esi
ret 4
loc_65d12c:
push eax
mov ecx, esi
call near ptr sub_65b820
push 0384h
mov ecx, esi
call near ptr sub_65b460
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
