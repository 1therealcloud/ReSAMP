.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _isspace:near
extern _strlen:near
extern sub_82bf62:near
public _atof
public loc_823cfa
public loc_823cfb
.text segment byte public use32 'CODE'
_atof:
push ebp
mov ebp, esp
sub esp, 018h
push esi
mov esi, dword ptr [ebp + 8]
jmp short loc_823cfb
loc_823cfa:
inc esi
loc_823cfb:
movzx eax, byte ptr [esi]
push eax
call near ptr _isspace
test eax, eax
pop ecx
jne short loc_823cfa
push eax
push eax
push esi
call near ptr _strlen
pop ecx
push eax
lea eax, [ebp - 018h]
push esi
push eax
call near ptr sub_82bf62
fld qword ptr [eax + 010h]
add esp, 014h
pop esi
leave
ret
.text ends
end
