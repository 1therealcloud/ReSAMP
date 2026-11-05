.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Znwj:near
extern sub_784bd1:near
extern sub_784e17:near
extern sub_7851ab:near
extern sub_785202:near
public ?AddInstruction@CBaseProgram@D3DXShader@@QAEIKII@Z
public loc_784f9d
public loc_784f9f
public loc_784fc5
public loc_784fca
public loc_784fd2
.text segment byte public use32 'CODE'
?AddInstruction@CBaseProgram@D3DXShader@@QAEIKII@Z:
push esi
push edi
push 038h
mov edi, ecx
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_784f9d
mov ecx, eax
call near ptr sub_7851ab
mov esi, eax
jmp short loc_784f9f
loc_784f9d:
xor esi, esi
loc_784f9f:
test esi, esi
je short loc_784fc5
push 0
push dword ptr [esp + 018h]
mov ecx, esi
push dword ptr [esp + 018h]
push dword ptr [esp + 018h]
call near ptr sub_785202
test eax, eax
jge short loc_784fca
push 1
mov ecx, esi
call near ptr sub_784bd1
loc_784fc5:
or eax, 0FFFFFFFFh
jmp short loc_784fd2
loc_784fca:
push esi
mov ecx, edi
call near ptr sub_784e17
loc_784fd2:
pop edi
pop esi
ret 0Ch
.text ends
end
