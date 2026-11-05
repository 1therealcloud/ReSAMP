.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ:near
extern aUnexpectedEl_0:byte
extern aUnexpectedElif:byte
public ?DoElif@CPreProcessor@D3DXShader@@IAEJH@Z
public loc_76c19a
public loc_76c1a9
public loc_76c1c7
public loc_76c1db
public loc_76c1dd
public loc_76c1ec
public loc_76c1ee
.text segment byte public use32 'CODE'
?DoElif@CPreProcessor@D3DXShader@@IAEJH@Z:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 050h]
mov eax, dword ptr [eax + 038h]
xor edx, edx
cmp eax, edx
jne short loc_76c19a
push offset aUnexpectedElif
push 05E4h
jmp short loc_76c1a9
loc_76c19a:
cmp dword ptr [eax + 8], edx
je short loc_76c1c7
push offset aUnexpectedEl_0
push 05E9h
loc_76c1a9:
lea eax, [esi + 060h]
push eax
lea eax, [esi + 4]
push eax
call near ptr ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ
add esp, 010h
mov dword ptr [esi + 02Ch], 1
mov eax, 080004005h
jmp short loc_76c1ee
loc_76c1c7:
cmp dword ptr [esp + 8], edx
je short loc_76c1db
cmp dword ptr [eax], edx
jne short loc_76c1db
cmp dword ptr [eax + 4], edx
je short loc_76c1db
xor ecx, ecx
inc ecx
jmp short loc_76c1dd
loc_76c1db:
xor ecx, ecx
loc_76c1dd:
cmp dword ptr [esp + 8], edx
mov dword ptr [esi + 03Ch], ecx
je short loc_76c1ec
mov dword ptr [eax], 1
loc_76c1ec:
xor eax, eax
loc_76c1ee:
pop esi
ret 4
.text ends
end
