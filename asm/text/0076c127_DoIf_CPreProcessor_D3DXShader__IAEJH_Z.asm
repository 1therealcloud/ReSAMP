.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CPPConditional@D3DXShader@@QAE@HH@Z:near
extern _Znwj:near
public ?DoIf@CPreProcessor@D3DXShader@@IAEJH@Z
public loc_76c146
public loc_76c148
public loc_76c153
public loc_76c174
public loc_76c176
public loc_76c17b
.text segment byte public use32 'CODE'
?DoIf@CPreProcessor@D3DXShader@@IAEJH@Z:
push esi
push 010h
mov esi, ecx
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_76c146
push dword ptr [esi + 038h]
mov ecx, eax
push dword ptr [esp + 0Ch]
call near ptr ??0CPPConditional@D3DXShader@@QAE@HH@Z
jmp short loc_76c148
loc_76c146:
xor eax, eax
loc_76c148:
test eax, eax
jne short loc_76c153
mov eax, 08007000Eh
jmp short loc_76c17b
loc_76c153:
mov ecx, dword ptr [esi + 050h]
mov ecx, dword ptr [ecx + 038h]
mov dword ptr [eax + 0Ch], ecx
mov ecx, dword ptr [esi + 050h]
mov dword ptr [ecx + 038h], eax
cmp dword ptr [esi + 038h], 0
je short loc_76c174
cmp dword ptr [esp + 8], 0
je short loc_76c174
xor eax, eax
inc eax
jmp short loc_76c176
loc_76c174:
xor eax, eax
loc_76c176:
mov dword ptr [esi + 03Ch], eax
xor eax, eax
loc_76c17b:
pop esi
ret 4
.text ends
end
