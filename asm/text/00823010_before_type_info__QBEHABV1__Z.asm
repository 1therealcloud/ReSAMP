.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _strcmp:near
extern unk_887ec4:byte
public ?before@type_info@@QBEHABV1@@Z
.text segment byte public use32 'CODE'
?before@type_info@@QBEHABV1@@Z:
mov eax, dword ptr [esp + 4]
add ecx, 9
push ecx
add eax, 9
push eax
call near ptr _strcmp
pop ecx
pop ecx
xor ecx, ecx
test eax, eax
setg cl
mov eax, ecx
ret 4
lea eax, [ecx + 8]
ret
mov eax, ecx
mov dword ptr [eax], offset unk_887ec4
ret 4
mov eax, ecx
ret 4
int 3
int 3
int 3
int 3
int 3
int 3
int 3
int 3
int 3
int 3
int 3
int 3
int 3
.text ends
end
