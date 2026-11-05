.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8COctTree5emptyEv:near
extern _ZTV8COctTree:byte
extern octTreePool:byte
extern unk_bc12e8:byte
extern unk_bc12f0:byte
public _ZN8COctTreeD2Ev
public loc_5a74dd
public loc_5a74df
.text segment byte public use32 'CODE'
_ZN8COctTreeD2Ev:
push esi
mov esi, ecx
mov dword ptr [esi], offset _ZTV8COctTree
call near ptr _ZN8COctTree5emptyEv
test byte ptr [esp + 8], 1
je short loc_5a74dd
mov edx, dword ptr ds:[octTreePool]
mov ecx, esi
sub ecx, edx
mov eax, 066666667h
imul ecx
sar edx, 4
mov eax, edx
shr eax, 01Fh
add edx, eax
mov eax, dword ptr ds:[unk_bc12e8]
or byte ptr [eax + edx*1], 080h
cmp edx, dword ptr ds:[unk_bc12f0]
mov eax, esi
jge short loc_5a74df
mov dword ptr ds:[unk_bc12f0], edx
pop esi
ret 4
loc_5a74dd:
mov eax, esi
loc_5a74df:
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
