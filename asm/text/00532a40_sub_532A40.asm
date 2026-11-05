.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN22CDamageAtomicModelInfo23m_bCreateDamagedVersionE:byte
public _sub_532A40
.text segment byte public use32 'CODE'
_sub_532A40:
mov al, byte ptr [esp + 4]
mov byte ptr ds:[_ZN22CDamageAtomicModelInfo23m_bCreateDamagedVersionE], al
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
