.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld25FindObjectsKindaCollidingERK7CVectorfbPssPP7CEntitybbbbb:near
extern fMinusOne:byte
public sub_616860
public loc_616879
public loc_616887
.text segment byte public use32 'CODE'
sub_616860:
fld dword ptr ds:[fMinusOne]
fcomp dword ptr [esp + 8]
fnstsw ax
test ah, 044h
jp short loc_616879
mov dword ptr [esp + 8], 03F400000h
loc_616879:
mov eax, dword ptr [esp + 0Ch]
cmp eax, -1
jne short loc_616887
mov eax, 2
loc_616887:
mov cl, byte ptr [esp + 01Ch]
mov dl, byte ptr [esp + 018h]
test cl, cl
setne cl
push 0
test dl, dl
setne dl
push ecx
mov cl, byte ptr [esp + 01Ch]
test cl, cl
push edx
mov edx, dword ptr [esp + 01Ch]
setne cl
push ecx
mov ecx, dword ptr [esp + 018h]
push 0
push edx
mov edx, dword ptr [esp + 01Ch]
push eax
lea eax, [esp + 038h]
push eax
push 1
push ecx
push edx
call near ptr _ZN6CWorld25FindObjectsKindaCollidingERK7CVectorfbPssPP7CEntitybbbbb
add esp, 02Ch
cmp word ptr [esp + 01Ch], 0
sete al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
