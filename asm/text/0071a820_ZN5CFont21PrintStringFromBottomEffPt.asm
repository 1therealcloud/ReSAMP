.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CFont11PrintStringEffPc:near
extern _ZN5CFont20ProcessCurrentStringEhffPt:near
extern fZero:byte
extern unk_858b8c:byte
extern unk_85950c:byte
extern unk_c71a68:byte
extern unk_c71a6c:byte
extern unk_c71a70:byte
extern unk_c71a74:byte
public _ZN5CFont21PrintStringFromBottomEffPt
public loc_71a89c
.text segment byte public use32 'CODE'
_ZN5CFont21PrintStringFromBottomEffPt:
push ecx
mov eax, dword ptr [esp + 0Ch]
push esi
mov esi, dword ptr [esp + 014h]
push edi
mov edi, dword ptr [esp + 010h]
push esi
push eax
push edi
push 0
call near ptr _ZN5CFont20ProcessCurrentStringEhffPt
fld dword ptr ds:[unk_c71a68]
fmul dword ptr ds:[unk_85950c]
movsx ecx, ax
mov dword ptr [esp + 018h], ecx
fmul dword ptr ds:[unk_858b8c]
add esp, 010h
fld dword ptr ds:[unk_c71a68]
db 0DCh,0C0h ; fadd st(0), st(0)
faddp st(1), st(0)
fimul dword ptr [esp + 8]
fsubr dword ptr [esp + 014h]
fstp dword ptr [esp + 014h]
fld dword ptr ds:[unk_c71a6c]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp short loc_71a89c
fld dword ptr ds:[unk_c71a70]
fsub dword ptr [esp + 010h]
fmul dword ptr ds:[unk_c71a6c]
fadd dword ptr ds:[unk_c71a74]
fsubr dword ptr [esp + 014h]
fstp dword ptr [esp + 014h]
loc_71a89c:
mov edx, dword ptr [esp + 014h]
push esi
push edx
push edi
call near ptr _ZN5CFont11PrintStringEffPc
add esp, 0Ch
pop edi
pop esi
pop ecx
ret
db 090h
.text ends
end
