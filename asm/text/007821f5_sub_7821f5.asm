.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Znwj:near
extern sub_782186:near
public sub_7821f5
public loc_78220d
public loc_78220f
public loc_782215
.text segment byte public use32 'CODE'
sub_7821f5:
push esi
push 030h
mov esi, ecx
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_78220d
mov ecx, eax
call near ptr sub_782186
jmp short loc_78220f
loc_78220d:
xor eax, eax
loc_78220f:
test eax, eax
jne short loc_782215
pop esi
ret
loc_782215:
push edi
push 8
pop ecx
add esi, 010h
lea edi, [eax + 010h]
rep movsd
pop edi
pop esi
ret
.text ends
end
