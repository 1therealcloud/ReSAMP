.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Znwj:near
extern sub_784b99:near
extern sub_784bf9:near
extern sub_7b4d5c:near
extern sub_7b4da6:near
public ?CopyPool@CBaseProgram@D3DXShader@@QAEIPAVCPool@2@@Z
public loc_784ff2
public loc_784ff4
public loc_785010
public loc_785015
public loc_78501d
.text segment byte public use32 'CODE'
?CopyPool@CBaseProgram@D3DXShader@@QAEIPAVCPool@2@@Z:
push esi
push edi
push 034h
mov edi, ecx
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_784ff2
mov ecx, eax
call near ptr sub_7b4d5c
mov esi, eax
jmp short loc_784ff4
loc_784ff2:
xor esi, esi
loc_784ff4:
test esi, esi
je short loc_785010
push dword ptr [esp + 0Ch]
mov ecx, esi
call near ptr sub_7b4da6
test eax, eax
jge short loc_785015
push 1
mov ecx, esi
call near ptr sub_784b99
loc_785010:
or eax, 0FFFFFFFFh
jmp short loc_78501d
loc_785015:
push esi
mov ecx, edi
call near ptr sub_784bf9
loc_78501d:
pop edi
pop esi
ret 4
.text ends
end
