.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPopulation__m_TranslationArray:byte
extern unk_c0ecc0:byte
public _sub_406F20
.text segment byte public use32 'CODE'
_sub_406F20:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 8]
lea edx, [ecx + eax*2]
add eax, edx
mov eax, dword ptr [eax*4 + CPopulation__m_TranslationArray]
movsx eax, word ptr [eax*2 + unk_c0ecc0]
ret
db 090h,090h,090h
.text ends
end
