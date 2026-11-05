.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_67ba80:near
public CTaskComplexStuckInAir__m24
public loc_67be42
.text segment byte public use32 'CODE'
CTaskComplexStuckInAir__m24:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [eax + 047Ch]
cmp word ptr [edx + 0272h], 2
push eax
jne short loc_67be42
push 0D0h
call near ptr sub_67ba80
ret 4
loc_67be42:
push 0CBh
call near ptr sub_67ba80
ret 4
db 090h
.text ends
end
