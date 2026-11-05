.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CCam22Using3rdPersonMouseCamEv:near
extern _ZN4CPad15bInvertLook4PadE:byte
extern __ftol2:near
extern unk_858b8c:byte
extern unk_b6f19c:byte
extern unk_b7345e:byte
public _ZN4CPad16LookAroundUpDownEv
public loc_540fa5
public loc_540fb1
public loc_540fcc
public loc_540fd8
public loc_540fdf
public loc_540ff6
public loc_54101b
public loc_541035
.text segment byte public use32 'CODE'
_ZN4CPad16LookAroundUpDownEv:
push ecx
mov al, byte ptr ds:[_ZN4CPad15bInvertLook4PadE]
test al, al
push esi
push edi
mov di, word ptr ds:[unk_b7345e]
mov word ptr [esp + 8], di
je short loc_540fa5
mov eax, dword ptr [esp + 8]
neg eax
mov dword ptr [esp + 8], eax
mov di, ax
loc_540fa5:
test di, di
movsx esi, di
mov eax, esi
jge short loc_540fb1
neg eax
loc_540fb1:
cmp eax, 064h
jle short loc_540fdf
cmp word ptr [ecx + 010Eh], 0
jne short loc_540fcc
cmp word ptr [ecx + 026h], 0
setne al
test al, al
jne short loc_540fdf
loc_540fcc:
test di, di
jle short loc_540fd8
pop edi
lea eax, [esi - 032h]
pop esi
pop ecx
ret
loc_540fd8:
pop edi
lea eax, [esi + 032h]
pop esi
pop ecx
ret
loc_540fdf:
mov ecx, offset unk_b6f19c
call near ptr _ZN4CCam22Using3rdPersonMouseCamEv
test al, al
je short loc_541035
test di, di
mov eax, esi
jge short loc_540ff6
neg eax
loc_540ff6:
cmp eax, 032h
jle short loc_541035
test di, di
pop edi
jle short loc_54101b
add esi, -032h
mov dword ptr [esp + 4], esi
fild dword ptr [esp + 4]
pop esi
fmul dword ptr ds:[unk_858b8c]
add esp, 4
jmp near ptr __ftol2
loc_54101b:
add esi, 032h
mov dword ptr [esp + 4], esi
fild dword ptr [esp + 4]
pop esi
fmul dword ptr ds:[unk_858b8c]
add esp, 4
jmp near ptr __ftol2
loc_541035:
pop edi
xor ax, ax
pop esi
pop ecx
ret
db 090h,090h,090h,090h
.text ends
end
