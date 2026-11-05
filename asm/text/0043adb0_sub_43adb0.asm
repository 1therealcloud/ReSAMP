.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CConversations16m_aConversationsE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern unk_9691c8:byte
extern unk_9691cc:byte
extern unk_9691d0:byte
extern unk_9691d8:byte
extern unk_969360:byte
extern unk_969368:byte
extern unk_969378:byte
extern unk_96937c:byte
extern unk_969570:byte
extern unk_969571:byte
extern unk_969578:byte
extern unk_96957a:byte
extern unk_96957c:byte
extern unk_969580:byte
extern unk_969584:byte
extern unk_969a20:byte
public sub_43adb0
public loc_43add0
public loc_43ade2
public loc_43ade7
public loc_43ae07
public loc_43ae0b
public loc_43ae10
public loc_43ae17
public loc_43ae20
public loc_43ae40
public loc_43ae44
public loc_43ae49
public loc_43ae51
public loc_43ae71
public loc_43ae80
public loc_43aea0
public loc_43aeb1
public loc_43aeb8
public loc_43aeca
public loc_43aee7
public loc_43af00
public loc_43af28
public loc_43af3c
public loc_43af54
public loc_43af5d
public loc_43af7c
public loc_43af85
public loc_43afae
.text segment byte public use32 'CODE'
sub_43adb0:
push ecx
push ebx
mov ebx, dword ptr ds:[unk_9691c8]
test ebx, ebx
push ebp
push esi
push edi
jle near ptr loc_43ae71
mov edi, offset unk_96937c
mov dword ptr [esp + 010h], ebx
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_43add0:
mov word ptr [edi + 2], 0FFFFh
mov word ptr [edi], 0FFFFh
xor edx, edx
mov ebp, offset unk_969360
loc_43ade2:
mov esi, ebp
lea eax, [edi - 014h]
loc_43ade7:
mov bl, byte ptr [eax]
mov cl, bl
cmp bl, byte ptr [esi]
jne short loc_43ae0b
test cl, cl
je short loc_43ae07
mov bl, byte ptr [eax + 1]
mov cl, bl
cmp bl, byte ptr [esi + 1]
jne short loc_43ae0b
add eax, 2
add esi, 2
test cl, cl
jne short loc_43ade7
loc_43ae07:
xor eax, eax
jmp short loc_43ae10
loc_43ae0b:
sbb eax, eax
sbb eax, -1
loc_43ae10:
test eax, eax
jne short loc_43ae17
mov word ptr [edi], dx
loc_43ae17:
mov esi, ebp
lea eax, [edi - 0Ch]
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_43ae20:
mov bl, byte ptr [eax]
mov cl, bl
cmp bl, byte ptr [esi]
jne short loc_43ae44
test cl, cl
je short loc_43ae40
mov bl, byte ptr [eax + 1]
mov cl, bl
cmp bl, byte ptr [esi + 1]
jne short loc_43ae44
add eax, 2
add esi, 2
test cl, cl
jne short loc_43ae20
loc_43ae40:
xor eax, eax
jmp short loc_43ae49
loc_43ae44:
sbb eax, eax
sbb eax, -1
loc_43ae49:
test eax, eax
jne short loc_43ae51
mov word ptr [edi + 2], dx
loc_43ae51:
mov ebx, dword ptr ds:[unk_9691c8]
inc edx
add ebp, 02Ch
cmp edx, ebx
jl short loc_43ade2
mov eax, dword ptr [esp + 010h]
add edi, 02Ch
dec eax
mov dword ptr [esp + 010h], eax
jne near ptr loc_43add0
loc_43ae71:
xor ecx, ecx
mov eax, offset _ZN14CConversations16m_aConversationsE
jmp short loc_43ae80
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_43ae80:
cmp dword ptr [eax], 0
je near ptr loc_43af28
add eax, 01Ch
inc ecx
cmp eax, offset unk_969368
jl short loc_43ae80
mov dword ptr [esp + 010h], 0
mov edi, dword ptr [esp + 010h]
loc_43aea0:
test ebx, ebx
jle near ptr loc_43afae
mov esi, ebx
mov edx, offset unk_969378
mov bl, 058h
loc_43aeb1:
xor ecx, ecx
mov eax, offset unk_969570
loc_43aeb8:
cmp byte ptr [eax], 0
je short loc_43af3c
add eax, 018h
inc ecx
cmp eax, offset unk_969a20
jl short loc_43aeb8
xor ecx, ecx
loc_43aeca:
mov dword ptr [edx], ecx
add edx, 02Ch
dec esi
jne short loc_43aeb1
mov ebx, dword ptr ds:[unk_9691c8]
test ebx, ebx
jle near ptr loc_43afae
mov esi, offset unk_96937c
mov ebp, ebx
loc_43aee7:
mov ecx, dword ptr [esi - 4]
lea ecx, [ecx + ecx*2]
shl ecx, 3
lea eax, [esi - 01Ch]
mov edx, ecx
sub edx, eax
lea edi, [edx + unk_969570]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_43af00:
mov dl, byte ptr [eax]
mov byte ptr [edi + eax*1], dl
inc eax
test dl, dl
jne short loc_43af00
mov ax, word ptr [esi]
test ax, ax
jl short loc_43af54
movsx eax, ax
imul eax, eax, 02Ch
mov dx, word ptr [eax + unk_969378]
mov word ptr [ecx + unk_969578], dx
jmp short loc_43af5d
loc_43af28:
imul ecx, ecx, 01Ch
add ecx, offset unk_9691d8
mov edi, ecx
mov dword ptr [esp + 010h], edi
jmp near ptr loc_43aea0
loc_43af3c:
lea eax, [ecx + ecx*2]
shl eax, 3
mov byte ptr [eax + unk_969570], bl
mov byte ptr [eax + unk_969571], 0
jmp near ptr loc_43aeca
loc_43af54:
mov word ptr [ecx + unk_969578], 0FFFFh
loc_43af5d:
mov ax, word ptr [esi + 2]
test ax, ax
jl short loc_43af7c
movsx eax, ax
imul eax, eax, 02Ch
mov dx, word ptr [eax + unk_969378]
mov word ptr [ecx + unk_96957a], dx
jmp short loc_43af85
loc_43af7c:
mov word ptr [ecx + unk_96957a], 0FFFFh
loc_43af85:
mov eax, dword ptr [esi + 4]
mov edx, dword ptr [esi + 8]
mov dword ptr [ecx + unk_96957c], eax
mov eax, dword ptr [esi + 0Ch]
add esi, 02Ch
dec ebp
mov dword ptr [ecx + unk_969580], edx
mov dword ptr [ecx + unk_969584], eax
jne near ptr loc_43aee7
mov edi, dword ptr [esp + 010h]
loc_43afae:
mov ecx, dword ptr ds:[unk_969378]
mov edx, ecx
lea eax, [edi + 8]
mov dword ptr [edi], ecx
mov ecx, dword ptr ds:[unk_9691cc]
push eax
mov dword ptr [edi + 4], edx
mov dword ptr [eax], ecx
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov cl, byte ptr [esp + 018h]
xor eax, eax
mov dword ptr [edi + 0Ch], edx
mov dword ptr [edi + 010h], eax
mov byte ptr [edi + 018h], 1
mov byte ptr [edi + 019h], cl
mov dword ptr [edi + 014h], eax
pop edi
pop esi
pop ebp
mov dword ptr ds:[unk_9691c8], eax
mov byte ptr ds:[unk_9691d0], al
pop ebx
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
