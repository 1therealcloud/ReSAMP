.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13MakeUpperCasePc:near
extern _ZN14CConversations16m_aConversationsE:byte
extern unk_9691d8:byte
extern unk_969368:byte
extern unk_969570:byte
public _ZN14CConversations20IsConversationAtNodeEPcP4CPed
public loc_43b00f
public loc_43b020
public loc_43b02d
public loc_43b031
public loc_43b034
public loc_43b03e
public loc_43b05f
public loc_43b083
public loc_43b091
.text segment byte public use32 'CODE'
_ZN14CConversations20IsConversationAtNodeEPcP4CPed:
mov edx, dword ptr [esp + 8]
xor ecx, ecx
mov eax, offset _ZN14CConversations16m_aConversationsE
push esi
lea esp, [esp]
loc_43b00f:
cmp dword ptr [eax], edx
je short loc_43b031
add eax, 01Ch
inc ecx
cmp eax, offset unk_969368
jl short loc_43b00f
xor esi, esi
loc_43b020:
mov eax, dword ptr [esi + 4]
test eax, eax
jl short loc_43b02d
cmp dword ptr [esi + 014h], 1
jne short loc_43b03e
loc_43b02d:
xor al, al
pop esi
ret
loc_43b031:
imul ecx, ecx, 01Ch
loc_43b034:
add ecx, offset unk_9691d8
mov esi, ecx
jmp short loc_43b020
loc_43b03e:
push edi
mov edi, dword ptr [esp + 0Ch]
push edi
call near ptr _Z13MakeUpperCasePc
mov eax, dword ptr [esi + 4]
add esp, 4
lea esi, [eax + eax*2]
mov eax, edi
pop edi
lea esi, [esi*8 + unk_969570]
push ebx
mov edi, edi
loc_43b05f:
mov dl, byte ptr [eax]
mov bl, byte ptr [esi]
mov cl, dl
cmp dl, bl
jne short loc_43b091
test cl, cl
je short loc_43b083
mov dl, byte ptr [eax + 1]
mov bl, byte ptr [esi + 1]
mov cl, dl
cmp dl, bl
jne short loc_43b091
add eax, 2
add esi, 2
test cl, cl
jne short loc_43b05f
loc_43b083:
xor eax, eax
xor ecx, ecx
test eax, eax
sete cl
pop ebx
mov al, cl
pop esi
ret
loc_43b091:
sbb eax, eax
sbb eax, -1
xor ecx, ecx
test eax, eax
sete cl
pop ebx
mov al, cl
pop esi
ret
jmp short loc_43b034
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
.text ends
end
