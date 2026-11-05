.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __errno:near
extern unk_c9c300:byte
public __setmode_lk
public loc_836a27
public loc_836a34
public loc_836a43
.text segment byte public use32 'CODE'
__setmode_lk:
mov eax, dword ptr [esp + 4]
mov ecx, eax
and eax, 01Fh
sar ecx, 5
mov ecx, dword ptr [ecx*4 + unk_c9c300]
lea eax, [eax + eax*8]
lea edx, [ecx + eax*4 + 4]
mov cl, byte ptr [edx]
xor eax, eax
mov al, cl
push esi
mov esi, 08000h
and eax, 080h
cmp dword ptr [esp + 0Ch], esi
jne short loc_836a27
and cl, 07Fh
jmp short loc_836a34
loc_836a27:
cmp dword ptr [esp + 0Ch], 04000h
jne short loc_836a43
or cl, 080h
loc_836a34:
neg eax
sbb eax, eax
and eax, 0FFFFC000h
add eax, esi
mov byte ptr [edx], cl
pop esi
ret
loc_836a43:
call near ptr __errno
mov dword ptr [eax], 016h
or eax, 0FFFFFFFFh
pop esi
ret
.text ends
end
