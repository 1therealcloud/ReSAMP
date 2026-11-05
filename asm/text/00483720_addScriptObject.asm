.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?getInstance@CDecisionMakerMgr@@SAPAV1@@Z:near
extern _ZN11CTheScripts23ScriptSequenceTaskArrayE:byte
extern g_pedGroups:byte
extern unk_a43f6a:byte
extern unk_a44072:byte
extern unk_a44112:byte
extern unk_a9126a:byte
extern unk_a94d6c:byte
extern unk_b71f82:byte
extern unk_c0aff4:byte
extern unk_c3a120:byte
public __addScriptObject
public loc_483738
public loc_483762
public loc_48377a
public loc_4837a0
public loc_4837b8
public loc_4837e0
public loc_4837ee
public loc_483814
public loc_48382c
public loc_48384b
public loc_483855
public loc_48386b
public loc_483895
public loc_4838ad
public loc_4838d3
public loc_4838eb
public loc_483910
public loc_48391f
public loc_483933
public loc_483959
public loc_483970
public loc_483974
.text segment byte public use32 'CODE'
__addScriptObject:
movzx ecx, byte ptr [esp + 8]
or eax, 0FFFFFFFFh
cmp ecx, 8
db 0Fh,087h,03Fh,02h,00h,00h ; ja 0x483970
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x483974]
dd offset loc_483974
loc_483738:
mov edx, dword ptr [esp + 4]
lea eax, [edx + edx*2]
xor ecx, ecx
mov cx, word ptr [eax*8 + unk_a9126a]
db 066h,081h,0F9h,0FEh,0FFh ; cmp cx, 0xfffe
jae short loc_483762
inc ecx
mov word ptr [eax*8 + unk_a9126a], cx
movzx eax, cx
shl eax, 010h
or eax, edx
ret
loc_483762:
mov word ptr [eax*8 + unk_a9126a], 1
movzx eax, word ptr [eax*8 + unk_a9126a]
shl eax, 010h
or eax, edx
ret
loc_48377a:
mov ecx, dword ptr [esp + 4]
xor eax, eax
mov ax, word ptr [ecx*8 + unk_a44112]
db 066h,03Dh,0FEh,0FFh ; cmp ax, 0xfffe
jae short loc_4837a0
inc eax
mov word ptr [ecx*8 + unk_a44112], ax
movzx eax, ax
shl eax, 010h
or eax, ecx
ret
loc_4837a0:
mov word ptr [ecx*8 + unk_a44112], 1
movzx eax, word ptr [ecx*8 + unk_a44112]
shl eax, 010h
or eax, ecx
ret
loc_4837b8:
mov edx, dword ptr [esp + 4]
mov eax, edx
imul eax, eax, 07Ch
lea eax, [eax + unk_a94d6c]
xor ecx, ecx
mov cx, word ptr [eax]
db 066h,081h,0F9h,0FEh,0FFh ; cmp cx, 0xfffe
jae short loc_4837e0
inc ecx
mov word ptr [eax], cx
movzx eax, cx
shl eax, 010h
or eax, edx
ret
loc_4837e0:
mov word ptr [eax], 1
movzx eax, word ptr [eax]
shl eax, 010h
or eax, edx
ret
loc_4837ee:
mov ecx, dword ptr [esp + 4]
xor eax, eax
mov ax, word ptr [ecx*8 + unk_a44072]
db 066h,03Dh,0FEh,0FFh ; cmp ax, 0xfffe
jae short loc_483814
inc eax
mov word ptr [ecx*8 + unk_a44072], ax
movzx eax, ax
shl eax, 010h
or eax, ecx
ret
loc_483814:
mov word ptr [ecx*8 + unk_a44072], 1
movzx eax, word ptr [ecx*8 + unk_a44072]
shl eax, 010h
or eax, ecx
ret
loc_48382c:
mov ecx, dword ptr [esp + 4]
xor eax, eax
mov ax, word ptr [ecx*4 + unk_a43f6a]
db 066h,03Dh,0FEh,0FFh ; cmp ax, 0xfffe
jae short loc_48384b
inc eax
mov word ptr [ecx*4 + unk_a43f6a], ax
jmp short loc_483855
loc_48384b:
mov word ptr [ecx*4 + unk_a43f6a], 1
loc_483855:
movzx eax, word ptr [ecx*4 + unk_a43f6a]
shl eax, 010h
mov byte ptr [ecx*4 + _ZN11CTheScripts23ScriptSequenceTaskArrayE], 1
or eax, ecx
ret
loc_48386b:
mov edx, dword ptr [esp + 4]
lea eax, [edx + edx*4]
xor ecx, ecx
mov cx, word ptr [eax*8 + unk_b71f82]
db 066h,081h,0F9h,0FEh,0FFh ; cmp cx, 0xfffe
jae short loc_483895
inc ecx
mov word ptr [eax*8 + unk_b71f82], cx
movzx eax, cx
shl eax, 010h
or eax, edx
ret
loc_483895:
mov word ptr [eax*8 + unk_b71f82], 1
movzx eax, word ptr [eax*8 + unk_b71f82]
shl eax, 010h
or eax, edx
ret
loc_4838ad:
mov ecx, dword ptr [esp + 4]
xor eax, eax
mov ax, word ptr [ecx*2 + unk_c3a120]
db 066h,03Dh,0FEh,0FFh ; cmp ax, 0xfffe
jae short loc_4838d3
inc eax
mov word ptr [ecx*2 + unk_c3a120], ax
movzx eax, ax
shl eax, 010h
or eax, ecx
ret
loc_4838d3:
mov word ptr [ecx*2 + unk_c3a120], 1
movzx eax, word ptr [ecx*2 + unk_c3a120]
shl eax, 010h
or eax, ecx
ret
loc_4838eb:
push esi
call near ptr ?getInstance@CDecisionMakerMgr@@SAPAV1@@Z
mov esi, dword ptr [esp + 8]
db 066h,081h,03Ch,075h ; cmp word ptr [esi*2 + 0xc0aff4], 0xfffe
dd offset unk_c0aff4
db 0FEh,0FFh
jae short loc_483910
call near ptr ?getInstance@CDecisionMakerMgr@@SAPAV1@@Z
inc word ptr [esi*2 + unk_c0aff4]
jmp short loc_48391f
loc_483910:
call near ptr ?getInstance@CDecisionMakerMgr@@SAPAV1@@Z
mov word ptr [esi*2 + unk_c0aff4], 1
loc_48391f:
call near ptr ?getInstance@CDecisionMakerMgr@@SAPAV1@@Z
movzx eax, word ptr [esi*2 + unk_c0aff4]
shl eax, 010h
or eax, esi
pop esi
ret
loc_483933:
mov ecx, dword ptr [esp + 4]
xor eax, eax
mov ax, word ptr [ecx*2 + g_pedGroups]
db 066h,03Dh,0FEh,0FFh ; cmp ax, 0xfffe
jae short loc_483959
inc eax
mov word ptr [ecx*2 + g_pedGroups], ax
movzx eax, ax
shl eax, 010h
or eax, ecx
ret
loc_483959:
mov word ptr [ecx*2 + g_pedGroups], 1
movzx eax, word ptr [ecx*2 + g_pedGroups]
shl eax, 010h
or eax, ecx
loc_483970:
ret
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_483974:
dd offset loc_483738
dd offset loc_48377a
dd offset loc_4837b8
dd offset loc_4837ee
dd offset loc_48382c
dd offset loc_48386b
dd offset loc_4838ad
dd offset loc_4838eb
dd offset loc_483933
nop
nop
nop
nop
nop
nop
nop
nop
.text ends
end
