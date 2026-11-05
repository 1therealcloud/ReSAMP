.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPopulation__m_TranslationArray:byte
extern unk_c0f358:byte
public sub_406e80
.text segment byte public use32 'CODE'
sub_406e80:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 0Ch]
lea edx, [ecx + eax*2]
mov ecx, dword ptr [esp + 8]
add eax, edx
mov eax, dword ptr [eax*4 + CPopulation__m_TranslationArray]
imul eax, eax, 015h
add eax, ecx
movzx eax, word ptr [eax*2 + unk_c0f358]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
