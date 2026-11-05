.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Znwj:near
extern sub_784bb5:near
extern sub_784cb1:near
extern sub_7856cd:near
extern sub_78572c:near
public sub_785022
public loc_78503d
public loc_78503f
public loc_78505b
public loc_785060
public loc_785068
.text segment byte public use32 'CODE'
sub_785022:
push esi
push edi
push 060h
mov edi, ecx
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_78503d
mov ecx, eax
call near ptr sub_7856cd
mov esi, eax
jmp short loc_78503f
loc_78503d:
xor esi, esi
loc_78503f:
test esi, esi
je short loc_78505b
push dword ptr [esp + 0Ch]
mov ecx, esi
call near ptr sub_78572c
test eax, eax
jge short loc_785060
push 1
mov ecx, esi
call near ptr sub_784bb5
loc_78505b:
or eax, 0FFFFFFFFh
jmp short loc_785068
loc_785060:
push esi
mov ecx, edi
call near ptr sub_784cb1
loc_785068:
pop edi
pop esi
ret 4
.text ends
end
