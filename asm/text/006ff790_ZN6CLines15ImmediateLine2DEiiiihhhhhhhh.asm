.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _im2DRenderLine:near
extern unk_c3efb8:byte
extern unk_c3efbc:byte
extern unk_c3efc8:byte
extern unk_c3efd4:byte
extern unk_c3efd8:byte
extern unk_c3efe4:byte
public _ZN6CLines15ImmediateLine2DEiiiihhhhhhhh
.text segment byte public use32 'CODE'
_ZN6CLines15ImmediateLine2DEiiiihhhhhhhh:
mov eax, dword ptr ds:[_RwEngineInstance]
push 1
push 8
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 0
push 6
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 1
push 0Ch
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 5
push 0Ah
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 6
push 0Bh
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 2
push 9
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 0
push 1
call dword ptr [eax + 020h]
fild dword ptr [esp + 03Ch]
movzx edx, byte ptr [esp + 050h]
xor ecx, ecx
mov ch, byte ptr [esp + 058h]
fstp dword ptr ds:[unk_c3efb8]
movzx eax, byte ptr [esp + 054h]
fild dword ptr [esp + 040h]
fstp dword ptr ds:[unk_c3efbc]
push 1
fild dword ptr [esp + 048h]
push 0
push 2
mov cl, byte ptr [esp + 058h]
fstp dword ptr ds:[unk_c3efd4]
push offset unk_c3efb8
fild dword ptr [esp + 058h]
fstp dword ptr ds:[unk_c3efd8]
shl ecx, 8
or ecx, edx
movzx edx, byte ptr [esp + 070h]
shl ecx, 8
or ecx, eax
movzx eax, byte ptr [esp + 074h]
mov dword ptr ds:[unk_c3efc8], ecx
xor ecx, ecx
mov ch, byte ptr [esp + 078h]
mov cl, byte ptr [esp + 06Ch]
shl ecx, 8
or ecx, edx
shl ecx, 8
or ecx, eax
mov dword ptr ds:[unk_c3efe4], ecx
call near ptr _im2DRenderLine
mov ecx, dword ptr ds:[_RwEngineInstance]
add esp, 048h
push 0
push 0Ch
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 1
push 6
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 1
push 8
call dword ptr [eax + 020h]
add esp, 018h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
