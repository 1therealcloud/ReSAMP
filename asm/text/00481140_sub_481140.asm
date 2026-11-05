.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTheScripts17BuildingSwapArrayE:byte
extern unk_a44a34:byte
extern unk_a44a38:byte
public sub_481140
public loc_481155
public loc_48116c
public loc_48116d
public loc_481177
public loc_4811a8
public loc_4811ac
public loc_4811c5
public loc_4811c6
public loc_4811d0
public loc_4811ed
public loc_4811f3
public loc_4811f4
.text segment byte public use32 'CODE'
sub_481140:
push esi
mov esi, dword ptr [esp + 8]
mov al, byte ptr [esi + 02Eh]
test al, al
jne near ptr loc_4811f4
xor ecx, ecx
xor dl, dl
push edi
loc_481155:
test dl, dl
jne short loc_481177
movzx eax, cx
lea eax, [eax + eax*2]
cmp dword ptr [eax*4 + _ZN11CTheScripts17BuildingSwapArrayE], esi
jne short loc_48116c
mov dl, 1
jmp short loc_48116d
loc_48116c:
inc ecx
loc_48116d:
cmp cx, 019h
jb short loc_481155
test dl, dl
je short loc_4811a8
loc_481177:
movzx eax, cx
mov ecx, dword ptr [esp + 014h]
lea eax, [eax + eax*2]
shl eax, 2
cmp ecx, dword ptr [eax + unk_a44a38]
jne short loc_4811ed
or ecx, 0FFFFFFFFh
pop edi
mov dword ptr [eax + _ZN11CTheScripts17BuildingSwapArrayE], 0
mov dword ptr [eax + unk_a44a38], ecx
mov dword ptr [eax + unk_a44a34], ecx
pop esi
ret
loc_4811a8:
xor ecx, ecx
lea ebx, [ebx]
loc_4811ac:
test dl, dl
jne short loc_4811d0
movzx eax, cx
lea eax, [eax + eax*2]
mov edi, dword ptr [eax*4 + _ZN11CTheScripts17BuildingSwapArrayE]
test edi, edi
jne short loc_4811c5
mov dl, 1
jmp short loc_4811c6
loc_4811c5:
inc ecx
loc_4811c6:
cmp cx, 019h
jb short loc_4811ac
test dl, dl
je short loc_4811f3
loc_4811d0:
mov edx, dword ptr [esp + 010h]
movzx eax, cx
mov ecx, dword ptr [esp + 014h]
lea eax, [eax + eax*2]
shl eax, 2
mov dword ptr [eax + _ZN11CTheScripts17BuildingSwapArrayE], esi
mov dword ptr [eax + unk_a44a38], edx
loc_4811ed:
mov dword ptr [eax + unk_a44a34], ecx
loc_4811f3:
pop edi
loc_4811f4:
pop esi
ret
db 0FFh,0B7h,0EBh,060h,090h,090h,090h,090h,090h,090h
.text ends
end
