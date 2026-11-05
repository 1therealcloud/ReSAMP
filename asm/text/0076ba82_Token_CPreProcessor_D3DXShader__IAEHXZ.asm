.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?GetToken@CTokenize@D3DXShader@@QAEJKPAUD3DXTOKEN@2@@Z:near
extern aDefine:byte
extern aDefined:byte
extern aElif:byte
extern aElse:byte
extern aEndif:byte
extern aError:byte
extern aIf:byte
extern aIfdef:byte
extern aIfndef:byte
extern aInclude:byte
extern aLine:byte
extern aPragma:byte
extern aUndef:byte
public ?Token@CPreProcessor@D3DXShader@@IAEHXZ
public loc_76bac5
public loc_76bae3
public loc_76bb14
public loc_76bb1c
public loc_76bb26
public loc_76bb5a
public loc_76bb76
public loc_76bb90
public loc_76bbaa
public loc_76bbc3
public loc_76bbdd
public loc_76bbf6
public loc_76bc10
public loc_76bc65
public loc_76bc93
public loc_76bc9d
public loc_76bcad
public loc_76bcb7
public loc_76bcc7
public loc_76bcd1
public loc_76bcf4
public loc_76bcfe
public loc_76bd08
public loc_76bd0f
public loc_76bd19
public loc_76bd31
public loc_76bd38
public loc_76bd3f
public loc_76bd4c
public loc_76bd71
public loc_76bd78
public loc_76bd7f
public loc_76bd86
public loc_76bd9e
public loc_76bda5
public loc_76bdac
public loc_76bdaf
.text segment byte public use32 'CODE'
?Token@CPreProcessor@D3DXShader@@IAEHXZ:
push ebx
push ebp
mov ebp, ecx
xor edx, edx
cmp dword ptr [ebp + 028h], edx
push esi
push edi
jne near ptr loc_76bda5
cmp dword ptr [ebp + 030h], edx
jne near ptr loc_76bda5
mov eax, dword ptr [ebp + 044h]
cmp eax, edx
lea ebx, [ebp + 060h]
je short loc_76bac5
push 8
pop ecx
lea esi, [eax + 010h]
mov edi, ebx
rep movsd
mov ecx, dword ptr [eax + 0Ch]
mov dword ptr [ebp + 044h], ecx
xor esi, esi
inc esi
mov dword ptr [eax + 0Ch], edx
mov edx, dword ptr [eax]
push esi
mov ecx, eax
call dword ptr [edx]
jmp short loc_76bae3
loc_76bac5:
mov eax, dword ptr [ebp + 080h]
mov ecx, dword ptr [ebp + 054h]
push ebx
or eax, 4
push eax
call near ptr ?GetToken@CTokenize@D3DXShader@@QAEJKPAUD3DXTOKEN@2@@Z
test eax, eax
jl near ptr loc_76bdac
xor esi, esi
inc esi
loc_76bae3:
mov ebx, dword ptr [ebx]
cmp ebx, esi
je near ptr loc_76bd3f
jle near ptr loc_76bd38
cmp ebx, 4
jle near ptr loc_76bd31
cmp ebx, 9
je short loc_76bb26
cmp ebx, 0Ah
je short loc_76bb1c
cmp ebx, 0Ch
je short loc_76bb14
cmp ebx, 0Dh
jne near ptr loc_76bd38
loc_76bb14:
mov dword ptr [ebp + 028h], esi
jmp near ptr loc_76bdac
loc_76bb1c:
mov eax, 0118h
jmp near ptr loc_76bdaf
loc_76bb26:
xor edx, edx
cmp dword ptr [ebp + 034h], edx
je near ptr loc_76bd19
cmp dword ptr [ebp + 038h], edx
mov eax, dword ptr [ebp + 068h]
mov dword ptr [ebp + 034h], edx
mov esi, eax
je near ptr loc_76bc65
push 7
mov edi, offset aDefine
pop ecx
xor edx, edx
repe cmpsb
jne short loc_76bb5a
mov eax, 0101h
jmp near ptr loc_76bdaf
loc_76bb5a:
push 6
pop edx
mov edi, offset aUndef
mov esi, eax
mov ecx, edx
xor ebx, ebx
repe cmpsb
jne short loc_76bb76
mov eax, 0102h
jmp near ptr loc_76bdaf
loc_76bb76:
push 5
mov edi, offset aLine
mov esi, eax
pop ecx
xor ebx, ebx
repe cmpsb
jne short loc_76bb90
mov eax, 0103h
jmp near ptr loc_76bdaf
loc_76bb90:
push 8
mov edi, offset aInclude
mov esi, eax
pop ecx
xor ebx, ebx
repe cmpsb
jne short loc_76bbaa
mov eax, 0104h
jmp near ptr loc_76bdaf
loc_76bbaa:
mov edi, offset aError
mov esi, eax
mov ecx, edx
xor ebx, ebx
repe cmpsb
jne short loc_76bbc3
mov eax, 0105h
jmp near ptr loc_76bdaf
loc_76bbc3:
push 3
mov edi, offset aIf
mov esi, eax
pop ecx
xor ebx, ebx
repe cmpsb
jne short loc_76bbdd
mov eax, 0106h
jmp near ptr loc_76bdaf
loc_76bbdd:
mov edi, offset aIfdef
mov esi, eax
mov ecx, edx
xor ebx, ebx
repe cmpsb
jne short loc_76bbf6
mov eax, 0107h
jmp near ptr loc_76bdaf
loc_76bbf6:
push 7
mov edi, offset aIfndef
mov esi, eax
pop ecx
xor ebx, ebx
repe cmpsb
jne short loc_76bc10
mov eax, 0108h
jmp near ptr loc_76bdaf
loc_76bc10:
push 5
mov edi, offset aElif
mov esi, eax
pop ecx
xor ebx, ebx
repe cmpsb
je near ptr loc_76bcf4
push 5
mov edi, offset aElse
mov esi, eax
pop ecx
xor ebx, ebx
repe cmpsb
je short loc_76bcad
mov ecx, edx
mov edi, offset aEndif
mov esi, eax
xor edx, edx
repe cmpsb
je near ptr loc_76bcc7
mov esi, eax
push 7
mov edi, offset aPragma
pop ecx
xor eax, eax
repe cmpsb
jne near ptr loc_76bd08
mov eax, 010Eh
jmp near ptr loc_76bdaf
loc_76bc65:
push 3
mov edi, offset aIf
pop ecx
xor ebx, ebx
repe cmpsb
je short loc_76bc93
push 6
mov edi, offset aIfdef
mov esi, eax
pop ecx
xor ebx, ebx
repe cmpsb
je short loc_76bc93
push 7
mov edi, offset aIfndef
mov esi, eax
pop ecx
xor ebx, ebx
repe cmpsb
jne short loc_76bc9d
loc_76bc93:
mov eax, 010Ch
jmp near ptr loc_76bdaf
loc_76bc9d:
push 5
mov edi, offset aElse
mov esi, eax
pop ecx
xor ebx, ebx
repe cmpsb
jne short loc_76bcb7
loc_76bcad:
mov eax, 010Ah
jmp near ptr loc_76bdaf
loc_76bcb7:
push 6
mov edi, offset aEndif
mov esi, eax
pop ecx
xor ebx, ebx
repe cmpsb
jne short loc_76bcd1
loc_76bcc7:
mov eax, 010Bh
jmp near ptr loc_76bdaf
loc_76bcd1:
mov esi, eax
push 5
mov edi, offset aElif
pop ecx
xor eax, eax
repe cmpsb
jne short loc_76bd08
mov eax, dword ptr [ebp + 050h]
mov eax, dword ptr [eax + 038h]
cmp eax, edx
je short loc_76bcf4
cmp dword ptr [eax + 4], edx
je short loc_76bcfe
cmp dword ptr [eax], edx
jne short loc_76bcfe
loc_76bcf4:
mov eax, 0109h
jmp near ptr loc_76bdaf
loc_76bcfe:
mov eax, 010Dh
jmp near ptr loc_76bdaf
loc_76bd08:
mov dword ptr [ebp + 034h], 1
loc_76bd0f:
mov eax, 0116h
jmp near ptr loc_76bdaf
loc_76bd19:
mov esi, dword ptr [ebp + 068h]
push 8
mov edi, offset aDefined
pop ecx
xor eax, eax
repe cmpsb
jne short loc_76bd0f
mov eax, 010Fh
jmp short loc_76bdaf
loc_76bd31:
mov eax, 0117h
jmp short loc_76bdaf
loc_76bd38:
mov eax, 0119h
jmp short loc_76bdaf
loc_76bd3f:
mov al, byte ptr [ebp + 069h]
test al, al
jne short loc_76bd4c
movsx eax, byte ptr [ebp + 068h]
jmp short loc_76bdaf
loc_76bd4c:
cmp byte ptr [ebp + 06Ah], 0
jne short loc_76bd38
cmp al, 03Dh
jne short loc_76bd86
movsx eax, byte ptr [ebp + 068h]
sub eax, 021h
je short loc_76bd7f
sub eax, 01Bh
je short loc_76bd78
dec eax
je short loc_76bd71
dec eax
jne short loc_76bd38
mov eax, 0111h
jmp short loc_76bdaf
loc_76bd71:
mov eax, 0112h
jmp short loc_76bdaf
loc_76bd78:
mov eax, 0110h
jmp short loc_76bdaf
loc_76bd7f:
mov eax, 0113h
jmp short loc_76bdaf
loc_76bd86:
mov cl, byte ptr [ebp + 068h]
db 03Ah,0C8h ; cmp cl, al
jne short loc_76bd38
cmp cl, 026h
je short loc_76bd9e
cmp cl, 07Ch
jne short loc_76bd38
mov eax, 0115h
jmp short loc_76bdaf
loc_76bd9e:
mov eax, 0114h
jmp short loc_76bdaf
loc_76bda5:
mov dword ptr [ebp + 060h], 0Ch
loc_76bdac:
or eax, 0FFFFFFFFh
loc_76bdaf:
pop edi
pop esi
pop ebp
pop ebx
ret
.text ends
end
