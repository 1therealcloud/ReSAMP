.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern _rand:near
extern unk_858b14:byte
extern unk_8e4cd0:byte
extern unk_c0ec78:byte
extern unk_c0ed38:byte
public _ZN8CCarCtrl20ChooseCarModelToLoadEi
public loc_421911
public loc_421962
.text segment byte public use32 'CODE'
_ZN8CCarCtrl20ChooseCarModelToLoadEi:
sub esp, 8
push ebp
push esi
push edi
mov edi, dword ptr [esp + 018h]
mov esi, edi
xor ebp, ebp
imul esi, esi, 017h
loc_421911:
movsx eax, word ptr [edi*2 + unk_c0ec78]
mov dword ptr [esp + 010h], eax
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 0Ch], eax
fild dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_858b14]
fild dword ptr [esp + 010h]
fmul st(0), st(1)
call near ptr __ftol2
fstp st(0)
add eax, esi
movzx eax, word ptr [eax*2 + unk_c0ed38]
lea ecx, [eax + eax*4]
cmp byte ptr [ecx*4 + unk_8e4cd0], 1
jne short loc_421962
inc ebp
cmp ebp, 010h
jl short loc_421911
or eax, 0FFFFFFFFh
loc_421962:
pop edi
pop esi
pop ebp
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
