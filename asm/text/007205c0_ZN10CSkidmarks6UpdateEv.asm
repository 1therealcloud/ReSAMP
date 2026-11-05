.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern unk_c79bfe:byte
extern unk_c7c6fe:byte
public _ZN10CSkidmarks6UpdateEv
public loc_7205d0
public loc_7205e3
public loc_720605
public loc_72061d
public loc_72062c
public loc_72062f
.text segment byte public use32 'CODE'
_ZN10CSkidmarks6UpdateEv:
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov eax, offset unk_c79bfe
jmp short loc_7205d0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_7205d0:
movzx ecx, byte ptr [eax]
dec ecx
je short loc_7205e3
dec ecx
jne short loc_72062f
cmp edx, dword ptr [eax - 0Ah]
jbe short loc_72062f
mov byte ptr [eax], 0
jmp short loc_72062f
loc_7205e3:
mov cl, byte ptr [eax + 1]
test cl, cl
jne short loc_72062f
cmp word ptr [eax - 2], 4
mov byte ptr [eax], 2
jge short loc_720605
lea ecx, [edx + 09C4h]
mov dword ptr [eax - 0Eh], ecx
lea ecx, [edx + 01388h]
jmp short loc_72062c
loc_720605:
cmp word ptr [eax - 2], 9
jge short loc_72061d
lea ecx, [edx + 01388h]
mov dword ptr [eax - 0Eh], ecx
lea ecx, [edx + 02710h]
jmp short loc_72062c
loc_72061d:
lea ecx, [edx + 02710h]
mov dword ptr [eax - 0Eh], ecx
lea ecx, [edx + 04E20h]
loc_72062c:
mov dword ptr [eax - 0Ah], ecx
loc_72062f:
mov byte ptr [eax + 1], 0
add eax, 0158h
cmp eax, offset unk_c7c6fe
jl short loc_7205d0
ret
.text ends
end
