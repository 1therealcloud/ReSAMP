.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Znwj:near
extern sub_784b99:near
extern sub_784bf9:near
extern sub_7b4d5c:near
extern sub_7b4d60:near
public ?AddPool@CBaseProgram@D3DXShader@@QAEIPBDKII@Z
public loc_784eea
public loc_784eec
public loc_784f14
public loc_784f19
public loc_784f21
.text segment byte public use32 'CODE'
?AddPool@CBaseProgram@D3DXShader@@QAEIPBDKII@Z:
push esi
push edi
push 034h
mov edi, ecx
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_784eea
mov ecx, eax
call near ptr sub_7b4d5c
mov esi, eax
jmp short loc_784eec
loc_784eea:
xor esi, esi
loc_784eec:
test esi, esi
je short loc_784f14
push dword ptr [esp + 018h]
mov ecx, esi
push dword ptr [esp + 018h]
push dword ptr [esp + 018h]
push dword ptr [esp + 018h]
call near ptr sub_7b4d60
test eax, eax
jge short loc_784f19
push 1
mov ecx, esi
call near ptr sub_784b99
loc_784f14:
or eax, 0FFFFFFFFh
jmp short loc_784f21
loc_784f19:
push esi
mov ecx, edi
call near ptr sub_784bf9
loc_784f21:
pop edi
pop esi
ret 010h
.text ends
end
