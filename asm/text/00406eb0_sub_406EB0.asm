.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPopulation__m_TranslationArray:byte
extern unk_c0f358:byte
public _sub_406EB0
.text segment byte public use32 'CODE'
_sub_406EB0:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 0Ch]
lea edx, [ecx + eax*2]
mov ecx, dword ptr [esp + 8]
add eax, edx
mov eax, dword ptr [eax*4 + CPopulation__m_TranslationArray]
imul eax, eax, 015h
add eax, ecx
xor ecx, ecx
cmp word ptr [eax*2 + unk_c0f358], 07D0h
sete cl
mov al, cl
ret
db 090h
.text ends
end
