.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7820b8
public loc_7820c1
public loc_7820dc
public loc_7820e2
public loc_7820e4
public loc_7820e8
public loc_7820ee
public loc_782110
public loc_782114
public loc_782121
public loc_782126
public loc_782134
public loc_782154
public loc_78215a
public loc_78217a
public loc_78217f
.text segment byte public use32 'CODE'
sub_7820b8:
mov edx, dword ptr [ecx]
cmp edx, dword ptr [eax]
je short loc_7820c1
xor eax, eax
ret
loc_7820c1:
cmp edx, 8
push esi
jg short loc_782126
cmp edx, 5
jge short loc_782114
test edx, edx
je short loc_7820dc
cmp edx, 1
je short loc_7820e8
jle short loc_782121
cmp edx, 4
jg short loc_782121
loc_7820dc:
mov ecx, dword ptr [ecx + 8]
cmp ecx, dword ptr [eax + 8]
loc_7820e2:
je short loc_782121
loc_7820e4:
xor eax, eax
pop esi
ret
loc_7820e8:
lea esi, [eax + 8]
lea eax, [ecx + 8]
loc_7820ee:
mov dl, byte ptr [eax]
mov cl, dl
cmp dl, byte ptr [esi]
jne near ptr loc_78217a
test cl, cl
je short loc_782110
mov dl, byte ptr [eax + 1]
mov cl, dl
cmp dl, byte ptr [esi + 1]
jne short loc_78217a
inc eax
inc eax
inc esi
inc esi
test cl, cl
jne short loc_7820ee
loc_782110:
xor eax, eax
jmp short loc_78217f
loc_782114:
fld qword ptr [ecx + 8]
fcomp qword ptr [eax + 8]
fnstsw ax
test ah, 044h
jp short loc_7820e4
loc_782121:
xor eax, eax
inc eax
pop esi
ret
loc_782126:
sub edx, 9
je short loc_782154
dec edx
jne short loc_782121
mov esi, dword ptr [eax + 8]
mov ecx, dword ptr [ecx + 8]
loc_782134:
mov dl, byte ptr [ecx]
mov al, dl
cmp dl, byte ptr [esi]
jne short loc_78217a
test al, al
je short loc_782110
mov dl, byte ptr [ecx + 1]
mov al, dl
cmp dl, byte ptr [esi + 1]
jne short loc_78217a
inc ecx
inc ecx
inc esi
inc esi
test al, al
jne short loc_782134
jmp short loc_782110
loc_782154:
mov esi, dword ptr [eax + 8]
mov ecx, dword ptr [ecx + 8]
loc_78215a:
mov dl, byte ptr [ecx]
mov al, dl
cmp dl, byte ptr [esi]
jne short loc_78217a
test al, al
je short loc_782110
mov dl, byte ptr [ecx + 1]
mov al, dl
cmp dl, byte ptr [esi + 1]
jne short loc_78217a
inc ecx
inc ecx
inc esi
inc esi
test al, al
jne short loc_78215a
jmp short loc_782110
loc_78217a:
sbb eax, eax
sbb eax, -1
loc_78217f:
test eax, eax
jmp near ptr loc_7820e2
.text ends
end
