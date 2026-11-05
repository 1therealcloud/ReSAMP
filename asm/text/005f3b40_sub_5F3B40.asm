.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_5f1600:near
extern sub_5f1fa0:near
public _sub_5F3B40
.text segment byte public use32 'CODE'
_sub_5F3B40:
mov ecx, dword ptr [esp + 8]
sub esp, 030h
push esi
mov esi, dword ptr [esp + 038h]
lea eax, [esp + 4]
push eax
push ecx
push esi
call near ptr sub_5f1fa0
mov edx, dword ptr [esp + 04Ch]
push edx
lea eax, [esp + 014h]
push eax
push esi
call near ptr sub_5f1600
add esp, 018h
pop esi
add esp, 030h
ret
.text ends
end
