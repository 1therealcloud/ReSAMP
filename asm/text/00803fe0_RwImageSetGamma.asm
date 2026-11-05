.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _pow:near
extern fOne:byte
extern sniperZoomValue:byte
extern unk_858b8c:byte
extern unk_859a3c:byte
extern unk_c9a65c:byte
public _RwImageSetGamma
public loc_80403a
.text segment byte public use32 'CODE'
_RwImageSetGamma:
push ebp
mov ebp, esp
and esp, 0FFFFFFF8h
sub esp, 01Ch
fld dword ptr [ebp + 8]
mov eax, dword ptr ds:[unk_c9a65c]
mov ecx, dword ptr ds:[_RwEngineInstance]
push esi
mov esi, 1
fstp dword ptr [eax + ecx*1 + 020Ch]
fld dword ptr ds:[fOne]
fdiv dword ptr [ebp + 8]
mov edx, dword ptr ds:[unk_c9a65c]
mov ecx, dword ptr ds:[_RwEngineInstance]
xor al, al
mov dword ptr [esp + 0Ch], esi
mov byte ptr [edx + ecx*1 + 0Ch], al
mov edx, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9a65c]
mov byte ptr [ecx + edx*1 + 010Ch], al
fstp dword ptr [esp + 010h]
loc_80403a:
fild dword ptr [esp + 0Ch]
sub esp, 010h
fmul dword ptr ds:[unk_859a3c]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 020h]
fstp qword ptr [esp + 8]
fld dword ptr [esp + 01Ch]
fstp qword ptr [esp]
call near ptr _pow
fmul dword ptr ds:[sniperZoomValue]
add esp, 010h
fadd dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 014h]
fnstcw word ptr [esp + 6]
fld dword ptr [esp + 014h]
mov ax, word ptr [esp + 6]
or ah, 0Ch
mov word ptr [esp + 4], ax
fldcw word ptr [esp + 4]
fistp dword ptr [esp + 018h]
fldcw word ptr [esp + 6]
fld dword ptr [ebp + 8]
mov edx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr ds:[unk_c9a65c]
mov cl, byte ptr [esp + 018h]
sub esp, 010h
add eax, edx
fstp qword ptr [esp + 8]
fld dword ptr [esp + 01Ch]
mov byte ptr [eax + esi*1 + 0Ch], cl
fstp qword ptr [esp]
call near ptr _pow
fmul dword ptr ds:[sniperZoomValue]
add esp, 010h
fadd dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 014h]
fnstcw word ptr [esp + 0Ah]
fld dword ptr [esp + 014h]
mov ax, word ptr [esp + 0Ah]
or ah, 0Ch
mov word ptr [esp + 8], ax
fldcw word ptr [esp + 8]
fistp dword ptr [esp + 01Ch]
fldcw word ptr [esp + 0Ah]
mov edx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr ds:[unk_c9a65c]
mov cl, byte ptr [esp + 01Ch]
add eax, edx
mov byte ptr [eax + esi*1 + 010Ch], cl
inc esi
cmp esi, 0100h
mov dword ptr [esp + 0Ch], esi
jl near ptr loc_80403a
mov eax, 1
pop esi
mov esp, ebp
pop ebp
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
