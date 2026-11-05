.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_6962a0:near
public CTaskComplexFollowLeaderInFormation__m24
public loc_696920
public loc_69692f
.text segment byte public use32 'CODE'
CTaskComplexFollowLeaderInFormation__m24:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [eax + 046Ch]
test dh, 1
push esi
je short loc_69692f
mov esi, dword ptr [eax + 058Ch]
test esi, esi
je short loc_69692f
mov edx, dword ptr [ecx + 010h]
test dword ptr [edx + 046Ch], 0100h
je short loc_696920
cmp dword ptr [edx + 058Ch], esi
jne short loc_696920
push eax
push 02C5h
call near ptr sub_6962a0
pop esi
ret 4
loc_696920:
push eax
push 02C0h
call near ptr sub_6962a0
pop esi
ret 4
loc_69692f:
push eax
push 038Bh
call near ptr sub_6962a0
pop esi
ret 4
db 090h,090h
.text ends
end
