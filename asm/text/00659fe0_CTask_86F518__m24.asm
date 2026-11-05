.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_658db0:near
public CTask_86F518__m24
public loc_659ffb
public loc_65a008
.text segment byte public use32 'CODE'
CTask_86F518__m24:
mov eax, dword ptr [ecx + 0Ch]
test eax, eax
je short loc_65a008
mov al, byte ptr [ecx + 014h]
test al, al
je short loc_659ffb
mov dword ptr [esp + 4], 02C7h
jmp near ptr sub_658db0
loc_659ffb:
mov dword ptr [esp + 4], 02C5h
jmp near ptr sub_658db0
loc_65a008:
mov dword ptr [esp + 4], 0390h
jmp near ptr sub_658db0
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
