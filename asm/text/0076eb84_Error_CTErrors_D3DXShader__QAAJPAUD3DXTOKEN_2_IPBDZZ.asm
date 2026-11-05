.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?PreformattedError@CTErrors@D3DXShader@@QAEJPBD@Z:near
extern __chkstk:near
extern __snprintf:near
extern __vsnprintf:near
extern aErrorXU:byte
extern aS:byte
extern aU:byte
public ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ
public loc_76ebc9
public loc_76ebd2
public loc_76ebda
public loc_76ebf0
public loc_76ebf4
public loc_76ec12
public loc_76ec16
public loc_76ec2d
.text segment byte public use32 'CODE'
?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ:
push ebp
mov ebp, esp
mov eax, 01000h
call near ptr __chkstk
push ebx
mov ebx, dword ptr [ebp + 0Ch]
test ebx, ebx
push esi
push edi
lea esi, [ebp - 01000h]
mov edi, 0FFEh
je short loc_76ebf4
mov eax, dword ptr [ebx + 010h]
test eax, eax
je short loc_76ebd2
push eax
push offset aS
lea eax, [ebp - 01000h]
push edi
push eax
call near ptr __snprintf
add esp, 010h
test eax, eax
jge short loc_76ebc9
mov eax, edi
loc_76ebc9:
lea esi, [ebp + eax*1 - 01000h]
sub edi, eax
loc_76ebd2:
mov eax, dword ptr [ebx + 014h]
test eax, eax
jne short loc_76ebda
inc eax
loc_76ebda:
push eax
push offset aU
push edi
push esi
call near ptr __snprintf
add esp, 010h
test eax, eax
jge short loc_76ebf0
mov eax, edi
loc_76ebf0:
add esi, eax
sub edi, eax
loc_76ebf4:
cmp dword ptr [ebp + 010h], 0
je short loc_76ec16
push dword ptr [ebp + 010h]
push offset aErrorXU
push edi
push esi
call near ptr __snprintf
add esp, 010h
test eax, eax
jge short loc_76ec12
mov eax, edi
loc_76ec12:
add esi, eax
sub edi, eax
loc_76ec16:
lea eax, [ebp + 018h]
push eax
push dword ptr [ebp + 014h]
push edi
push esi
call near ptr __vsnprintf
add esp, 010h
test eax, eax
jge short loc_76ec2d
mov eax, edi
loc_76ec2d:
mov ecx, dword ptr [ebp + 8]
add esi, eax
and byte ptr [esi + 1], 0
lea eax, [ebp - 01000h]
mov byte ptr [esi], 0Ah
inc dword ptr [ecx + 8]
push eax
call near ptr ?PreformattedError@CTErrors@D3DXShader@@QAEJPBD@Z
pop edi
pop esi
pop ebx
leave
ret
.text ends
end
