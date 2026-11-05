.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CFont20ProcessCurrentStringEhffPt:near
extern unk_858b8c:byte
extern unk_858b90:byte
extern unk_85950c:byte
extern unk_c71a68:byte
extern unk_c71a79:byte
extern unk_c71a7a:byte
extern unk_c71a88:byte
extern unk_c71a8c:byte
extern unk_c71a90:byte
public _ZN5CFont11GetTextRectEP5CRectffPt
public loc_71a677
public loc_71a699
public loc_71a6ab
public loc_71a6b1
.text segment byte public use32 'CODE'
_ZN5CFont11GetTextRectEP5CRectffPt:
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 8]
push eax
push ecx
push edx
push 0
call near ptr _ZN5CFont20ProcessCurrentStringEhffPt
mov cl, byte ptr ds:[unk_c71a79]
add esp, 010h
test cl, cl
je short loc_71a677
fld dword ptr ds:[unk_c71a8c]
mov ecx, dword ptr [esp + 4]
fmul dword ptr ds:[unk_858b8c]
fadd dword ptr ds:[unk_858b90]
fsubr dword ptr [esp + 8]
fstp dword ptr [ecx]
fld dword ptr ds:[unk_c71a8c]
fmul dword ptr ds:[unk_858b8c]
fadd dword ptr ds:[unk_858b90]
fadd dword ptr [esp + 8]
jmp short loc_71a6b1
loc_71a677:
mov cl, byte ptr ds:[unk_c71a7a]
test cl, cl
mov ecx, dword ptr [esp + 4]
je short loc_71a699
fld dword ptr ds:[unk_c71a90]
fsub dword ptr ds:[unk_858b90]
fstp dword ptr [ecx]
fld dword ptr [esp + 8]
jmp short loc_71a6ab
loc_71a699:
fld dword ptr [esp + 8]
fsub dword ptr ds:[unk_858b90]
fstp dword ptr [ecx]
fld dword ptr ds:[unk_c71a88]
loc_71a6ab:
fadd dword ptr ds:[unk_858b90]
loc_71a6b1:
fstp dword ptr [ecx + 8]
movzx eax, al
fld dword ptr [esp + 0Ch]
mov dword ptr [esp + 4], eax
fsub dword ptr ds:[unk_858b90]
fstp dword ptr [ecx + 4]
fld dword ptr ds:[unk_c71a68]
fmul dword ptr ds:[unk_85950c]
fmul dword ptr ds:[unk_858b8c]
fld dword ptr ds:[unk_c71a68]
db 0DCh,0C0h ; fadd st(0), st(0)
faddp st(1), st(0)
fimul dword ptr [esp + 4]
fadd dword ptr [esp + 0Ch]
fadd dword ptr ds:[unk_858b90]
fstp dword ptr [ecx + 0Ch]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
