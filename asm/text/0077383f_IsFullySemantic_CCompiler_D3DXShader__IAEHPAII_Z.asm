.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?GetArgument@CBaseProgram@D3DXShader@@QAEPAVCArgument@2@I@Z:near
public ?IsFullySemantic@CCompiler@D3DXShader@@IAEHPAII@Z
public loc_77384b
public loc_77386b
public loc_77386e
public loc_773873
.text segment byte public use32 'CODE'
?IsFullySemantic@CCompiler@D3DXShader@@IAEHPAII@Z:
push esi
xor esi, esi
cmp dword ptr [esp + 0Ch], esi
push edi
mov edi, ecx
jbe short loc_77386b
loc_77384b:
mov eax, dword ptr [esp + 0Ch]
push dword ptr [eax + esi*4]
mov ecx, dword ptr [edi + 8]
call near ptr ?GetArgument@CBaseProgram@D3DXShader@@QAEPAVCArgument@2@I@Z
test eax, eax
je short loc_773873
cmp dword ptr [eax + 04Ch], 0
je short loc_773873
inc esi
cmp esi, dword ptr [esp + 010h]
jb short loc_77384b
loc_77386b:
xor eax, eax
inc eax
loc_77386e:
pop edi
pop esi
ret 8
loc_773873:
xor eax, eax
jmp short loc_77386e
.text ends
end
