.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Znwj:near
extern sub_784bb5:near
extern sub_784cb1:near
extern sub_7856cd:near
extern sub_7856d1:near
public ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
public loc_784f41
public loc_784f43
public loc_784f70
public loc_784f75
public loc_784f7d
.text segment byte public use32 'CODE'
?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z:
push esi
push edi
push 060h
mov edi, ecx
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_784f41
mov ecx, eax
call near ptr sub_7856cd
mov esi, eax
jmp short loc_784f43
loc_784f41:
xor esi, esi
loc_784f43:
test esi, esi
je short loc_784f70
fld qword ptr [esp + 018h]
push ecx
push ecx
fstp qword ptr [esp]
push dword ptr [esp + 01Ch]
mov ecx, esi
push dword ptr [esp + 01Ch]
push dword ptr [esp + 01Ch]
call near ptr sub_7856d1
test eax, eax
jge short loc_784f75
push 1
mov ecx, esi
call near ptr sub_784bb5
loc_784f70:
or eax, 0FFFFFFFFh
jmp short loc_784f7d
loc_784f75:
push esi
mov ecx, edi
call near ptr sub_784cb1
loc_784f7d:
pop edi
pop esi
ret 014h
.text ends
end
