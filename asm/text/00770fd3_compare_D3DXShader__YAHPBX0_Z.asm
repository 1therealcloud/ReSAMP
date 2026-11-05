.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aR_:byte
extern aV_:byte
public ?compare@D3DXShader@@YAHPBX0@Z
public loc_77101a
public loc_771038
public loc_77103c
public loc_771041
public loc_771051
public loc_771056
public loc_771059
public loc_77105d
public loc_77107b
.text segment byte public use32 'CODE'
?compare@D3DXShader@@YAHPBX0@Z:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [eax]
mov edx, dword ptr [ecx]
mov eax, dword ptr [esp + 8]
mov eax, dword ptr [eax]
push esi
mov ecx, offset aV_
mov esi, ecx
mov si, word ptr [esi]
cmp si, word ptr [edx]
push edi
je short loc_771059
mov esi, offset aR_
mov edi, esi
mov di, word ptr [edi]
cmp di, word ptr [edx]
je short loc_771059
mov edi, dword ptr [eax]
mov cx, word ptr [ecx]
cmp cx, word ptr [edi]
je short loc_771059
mov cx, word ptr [esi]
cmp cx, word ptr [edi]
je short loc_771059
lea esi, [edi + 2]
lea eax, [edx + 2]
push ebx
loc_77101a:
mov bl, byte ptr [eax]
mov cl, bl
cmp bl, byte ptr [esi]
jne short loc_77103c
test cl, cl
je short loc_771038
mov bl, byte ptr [eax + 1]
mov cl, bl
cmp bl, byte ptr [esi + 1]
jne short loc_77103c
inc eax
inc eax
inc esi
inc esi
test cl, cl
jne short loc_77101a
loc_771038:
xor eax, eax
jmp short loc_771041
loc_77103c:
sbb eax, eax
sbb eax, -1
loc_771041:
test eax, eax
pop ebx
jne short loc_771056
push 2
pop ecx
mov esi, edx
xor eax, eax
repe cmpsb
je short loc_771056
loc_771051:
sbb eax, eax
sbb eax, -1
loc_771056:
pop edi
pop esi
ret
loc_771059:
mov eax, dword ptr [eax]
mov esi, edx
loc_77105d:
mov dl, byte ptr [esi]
mov cl, dl
cmp dl, byte ptr [eax]
jne short loc_771051
test cl, cl
je short loc_77107b
mov dl, byte ptr [esi + 1]
mov cl, dl
cmp dl, byte ptr [eax + 1]
jne short loc_771051
inc esi
inc esi
inc eax
inc eax
test cl, cl
jne short loc_77105d
loc_77107b:
xor eax, eax
jmp short loc_771056
.text ends
end
