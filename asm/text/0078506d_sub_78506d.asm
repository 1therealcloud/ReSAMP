.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Znwj:near
extern sub_784bd1:near
extern sub_784e17:near
extern sub_7851ab:near
extern sub_78543d:near
public sub_78506d
public loc_785088
public loc_78508a
public loc_7850a6
public loc_7850ab
public loc_7850b3
.text segment byte public use32 'CODE'
sub_78506d:
push esi
push edi
push 038h
mov edi, ecx
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_785088
mov ecx, eax
call near ptr sub_7851ab
mov esi, eax
jmp short loc_78508a
loc_785088:
xor esi, esi
loc_78508a:
test esi, esi
je short loc_7850a6
push dword ptr [esp + 0Ch]
mov ecx, esi
call near ptr sub_78543d
test eax, eax
jge short loc_7850ab
push 1
mov ecx, esi
call near ptr sub_784bd1
loc_7850a6:
or eax, 0FFFFFFFFh
jmp short loc_7850b3
loc_7850ab:
push esi
mov ecx, edi
call near ptr sub_784e17
loc_7850b3:
pop edi
pop esi
ret 4
.text ends
end
