.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern _floor:near
extern unk_858b34:byte
extern unk_858b38:byte
public sub_6e76f0
public loc_6e7755
.text segment byte public use32 'CODE'
sub_6e76f0:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
fld dword ptr [edi]
sub esp, 8
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
call near ptr __ftol2
fld dword ptr [edi + 4]
fmul dword ptr ds:[unk_858b38]
mov esi, eax
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov edx, dword ptr [esp + 010h]
cmp esi, edx
jl short loc_6e7755
mov ecx, 078h
sub ecx, edx
cmp esi, ecx
jge short loc_6e7755
cmp eax, edx
jl short loc_6e7755
cmp eax, ecx
jge short loc_6e7755
pop edi
xor al, al
pop esi
ret
loc_6e7755:
pop edi
mov al, 1
pop esi
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
